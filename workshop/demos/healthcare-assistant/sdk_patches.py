"""Workarounds for bugs in the Splunk AO / galileo_core SDK.

Self-deadlock in EventLoopThreadPool (galileo_core.helpers.event_loop_thread_pool)
------------------------------------------------------------------------------
SplunkAOLogger.start_session() runs a coroutine on one of the pool's 16 event-loop
threads. That coroutine calls synchronous SDK code (AgentStreams.get ->
ApiClient.request -> async_run), which submits ANOTHER coroutine to the same pool
and blocks on the result. EventLoopThreadPool.submit() picks the target thread with
random.choice(), so 1 time in 16 it picks the very thread that is blocked waiting,
the coroutine can never run, and start_session() hangs forever. Because our own
shared agent loop is blocked inside start_session(), every later query on that
back-end hangs too, until the pod is restarted.

Observed as: `/query start` followed by silence (no LLM call, no error), roughly 6%
of fresh back-ends, and every later query on the wedged back-end.

Fix: when a blocking submit() is made FROM one of the pool's own threads, never
pick that thread as the target. Remove once the SDK fixes this upstream.
"""
from __future__ import annotations

import logging
import random
import threading

logger = logging.getLogger("healthcare.sdk_patches")


def apply() -> bool:
    """Install the workaround. Returns True if active, False if it could not be applied."""
    try:
        from galileo_core.helpers import event_loop_thread_pool as elp
    except Exception as e:  # SDK layout changed or not installed
        logger.warning("EventLoopThreadPool patch not applied (import failed): %s", e)
        return False

    cls = getattr(elp, "EventLoopThreadPool", None)
    if cls is None or not hasattr(cls, "submit"):
        logger.warning("EventLoopThreadPool patch not applied (unexpected SDK layout)")
        return False
    if getattr(cls.submit, "_nested_safe", False):
        return True

    original = cls.submit

    def submit(self, async_fn, wait_for_result: bool = True):
        if wait_for_result and not getattr(elp, "_GEVENT_PATCHED", False):
            current = threading.current_thread()
            threads = list(getattr(self, "threads", []) or [])
            if len(threads) > 1 and any(t is current for t in threads):
                # Nested blocking call from one of our own loop threads: avoid
                # targeting ourselves (self-deadlock).
                others = [t for t in threads if t is not current]
                return random.choice(others).submit(async_fn, wait_for_result)
        return original(self, async_fn, wait_for_result)

    submit._nested_safe = True  # type: ignore[attr-defined]
    cls.submit = submit  # type: ignore[method-assign]
    logger.info("Applied EventLoopThreadPool nested-submit deadlock workaround")
    return True
