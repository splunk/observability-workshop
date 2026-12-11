#!/usr/bin/env python3
"""ShopEasy customer journeys driven through headless Chrome.

Each journey runs in a fresh browser, so every journey is a new browser
session in EUM. Pages load the AppDynamics browser agent, so the journeys
produce page views, Ajax requests, JavaScript errors and correlated
backend transactions.
"""
import argparse
import logging
import random
import signal
import threading
import time

from selenium import webdriver
from selenium.common.exceptions import WebDriverException
from selenium.webdriver.common.by import By
from selenium.webdriver.support import expected_conditions as EC
from selenium.webdriver.support.ui import Select, WebDriverWait

APPROVED_CARD = "4111 1111 1111 1111"
DECLINED_CARD = "4000 0000 0000 0002"
SEARCH_TERMS = ["headphones", "tent", "espresso", "jacket", "camera", "backpack", "watch",
                "vintage", "observability", "running", "linen", "skilet", "drone"]
CATEGORIES = ["Electronics", "Home", "Outdoors", "Books", "Apparel"]
CUSTOMERS = [f"C{1001 + i}" for i in range(40)]
WINDOW_SIZES = ["1920,1080", "1440,900", "1366,768", "390,844"]

log = logging.getLogger("shopeasy-load")
stop_event = threading.Event()


class Shopper:
    def __init__(self, base_url, think):
        self.base_url = base_url.rstrip("/")
        self.think = think
        options = webdriver.ChromeOptions()
        options.add_argument("--headless=new")
        options.add_argument("--no-sandbox")
        options.add_argument("--disable-dev-shm-usage")
        options.add_argument("--ignore-certificate-errors")
        options.add_argument(f"--window-size={random.choice(WINDOW_SIZES)}")
        options.accept_insecure_certs = True
        self.driver = webdriver.Chrome(options=options)
        self.driver.set_page_load_timeout(60)
        self.wait = WebDriverWait(self.driver, 20)

    def pause(self):
        time.sleep(random.uniform(*self.think))

    def open(self, path):
        self.driver.get(self.base_url + path)
        self.wait.until(lambda d: d.execute_script("return document.readyState") == "complete")
        self.pause()

    def click(self, by, value):
        self.wait.until(EC.element_to_be_clickable((by, value))).click()
        self.wait.until(lambda d: d.execute_script("return document.readyState") == "complete")
        self.pause()

    def login(self):
        self.open(f"/login?customer={random.choice(CUSTOMERS)}")

    def search(self, term=None):
        box = self.wait.until(EC.presence_of_element_located((By.ID, "search-input")))
        box.clear()
        box.send_keys(term or random.choice(SEARCH_TERMS))
        self.click(By.ID, "search-button")

    def open_category(self):
        self.open(f"/category?name={random.choice(CATEGORIES)}")

    def open_random_product(self):
        links = self.driver.find_elements(By.CSS_SELECTOR, "a.product-link")
        if not links:
            return False
        random.choice(links).click()
        self.wait.until(EC.presence_of_element_located((By.ID, "add-to-cart")))
        self.pause()
        return True

    def add_to_cart(self):
        before = int(self.driver.find_element(By.ID, "cart-count").text or 0)
        Select(self.driver.find_element(By.ID, "qty")).select_by_visible_text(str(random.choice([1, 1, 1, 2, 3])))
        self.driver.find_element(By.ID, "add-to-cart").click()
        self.wait.until(lambda d: int(d.find_element(By.ID, "cart-count").text or 0) > before)
        self.pause()

    def checkout(self, card):
        self.click(By.ID, "cart-link")
        self.click(By.ID, "checkout-button")
        card_field = self.wait.until(EC.presence_of_element_located((By.ID, "card-number")))
        card_field.send_keys(card)
        self.click(By.ID, "place-order")
        if self.driver.find_elements(By.ID, "order-ref"):
            return "confirmed " + self.driver.find_element(By.ID, "order-ref").text
        if self.driver.find_elements(By.ID, "checkout-error"):
            return "rejected: " + self.driver.find_element(By.ID, "checkout-error").text
        return "error page"

    def finish(self):
        # Give the browser agent time to send its last beacons before the browser closes.
        time.sleep(3)
        self.driver.quit()


def browse(s):
    s.open("/")
    s.open_category()
    s.open_random_product()
    s.open("/")
    return "browsed"


def search_and_view(s):
    s.open("/")
    s.search()
    s.open_random_product()
    if random.random() < 0.3:
        s.driver.back()
        s.pause()
        s.open_random_product()
    return "searched"


def purchase(s, card=APPROVED_CARD):
    s.login()
    s.search()
    if not s.open_random_product():
        s.open_category()
        s.open_random_product()
    s.add_to_cart()
    if random.random() < 0.4:
        s.open_category()
        if s.open_random_product():
            s.add_to_cart()
    return s.checkout(card)


def abandoned_cart(s):
    s.login()
    s.open_category()
    if s.open_random_product():
        s.add_to_cart()
    s.click(By.ID, "cart-link")
    return "abandoned cart"


def declined_purchase(s):
    return purchase(s, card=DECLINED_CARD)


def big_ticket_purchase(s):
    s.login()
    s.open("/product?id=105")
    s.add_to_cart()
    return s.checkout(APPROVED_CARD)


def robot_vacuum_visit(s):
    s.open("/")
    s.open("/product?id=203")
    return "viewed product with JS error"


JOURNEYS = [
    (browse, 20),
    (search_and_view, 20),
    (purchase, 30),
    (abandoned_cart, 12),
    (declined_purchase, 6),
    (big_ticket_purchase, 6),
    (robot_vacuum_visit, 6),
]


def user_loop(user_id, args):
    weights = [w for _, w in JOURNEYS]
    while not stop_event.is_set():
        journey = random.choices(JOURNEYS, weights=weights)[0][0]
        started = time.time()
        shopper = None
        try:
            shopper = Shopper(args.base_url, (args.think_min, args.think_max))
            result = journey(shopper)
            log.info("user %d %-20s %-40s %.1fs", user_id, journey.__name__, result, time.time() - started)
        except WebDriverException as e:
            log.warning("user %d %s failed: %s", user_id, journey.__name__, e.msg.splitlines()[0] if e.msg else e)
        except Exception as e:  # keep the load running whatever a single journey does
            log.warning("user %d %s failed: %s", user_id, journey.__name__, e)
        finally:
            if shopper:
                try:
                    shopper.finish()
                except WebDriverException:
                    pass
        stop_event.wait(random.uniform(args.pause_min, args.pause_max))
    log.info("user %d stopped", user_id)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--base-url", default="http://localhost:8080")
    parser.add_argument("--users", type=int, default=3, help="concurrent browsers")
    parser.add_argument("--think-min", type=float, default=1.0)
    parser.add_argument("--think-max", type=float, default=4.0)
    parser.add_argument("--pause-min", type=float, default=2.0, help="seconds between journeys per user")
    parser.add_argument("--pause-max", type=float, default=8.0)
    parser.add_argument("--once", action="store_true", help="run each journey once, then exit")
    args = parser.parse_args()

    logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
    signal.signal(signal.SIGTERM, lambda *_: stop_event.set())
    signal.signal(signal.SIGINT, lambda *_: stop_event.set())

    if args.once:
        for journey, _ in JOURNEYS:
            shopper = Shopper(args.base_url, (0.5, 1.0))
            try:
                log.info("%-20s %s", journey.__name__, journey(shopper))
            finally:
                shopper.finish()
        return

    threads = [threading.Thread(target=user_loop, args=(i + 1, args), daemon=True) for i in range(args.users)]
    for i, t in enumerate(threads):
        t.start()
        time.sleep(5 if i < len(threads) - 1 else 0)
    while any(t.is_alive() for t in threads):
        time.sleep(1)


if __name__ == "__main__":
    main()
