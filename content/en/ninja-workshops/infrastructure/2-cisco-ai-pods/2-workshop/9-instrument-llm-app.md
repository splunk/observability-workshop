---
title: Instrument the LLM Application
linkTitle: 9. Instrument the LLM Application
weight: 9
time: 10 minutes
---

## Instrument the Application with OpenTelemetry

### Instrumentation Packages

To capture metrics, traces, and logs from our application, we've instrumented it with OpenTelemetry.
This required adding the following package to the `requirements.txt` file (which ultimately gets
installed with `pip install`):

````
splunk-opentelemetry==2.14.0
````

We also added the following to the `Dockerfile` used to build the
container image for this application, to install additional OpenTelemetry
instrumentation packages:

``` dockerfile
# Add additional OpenTelemetry instrumentation packages
RUN opentelemetry-bootstrap --action=install
```

Then we modified the `ENTRYPOINT` in the `Dockerfile` to call `opentelemetry-instrument`
when running the application:

``` dockerfile
ENTRYPOINT ["opentelemetry-instrument", "flask", "run", "-p", "8080", "--host", "0.0.0.0"]
```

Finally, to enhance the traces and metrics collected with OpenTelemetry from this
LangChain application, we added the OpenTelemetry GenAI instrumentation package for LangChain:

````
opentelemetry-instrumentation-genai-langchain==1.3b0
````

### Environment Variables

To instrument the application with OpenTelemetry, we also included several
environment variables in the Kubernetes manifest file used to deploy the application:

``` yaml
  env:
    - name: OTEL_SERVICE_NAME
      value: "llm-app"
    - name: OTEL_EXPORTER_OTLP_ENDPOINT
      value: "http://splunk-otel-collector-agent:4317"
    - name: OTEL_EXPORTER_OTLP_PROTOCOL
      value: "grpc"
      # filter out health check requests to the root URL
    - name: OTEL_PYTHON_EXCLUDED_URLS
      value: "^(https?://)?[^/]+(/)?$"
    - name: OTEL_PYTHON_DISABLED_INSTRUMENTATIONS
      value: "httpx,requests"
    - name: OTEL_EXPORTER_OTLP_METRICS_TEMPORALITY_PREFERENCE
      value: "delta"
    - name: SPLUNK_PROFILER_ENABLED
      value: "true"
```

### Send Traces to Splunk Agent Observability

In addition to Splunk Observability Cloud APM, the application also sends traces to
**Splunk Agent Observability**, using the `splunk-ao` package that we added to `requirements.txt`:

````
splunk-ao==0.9.0
````

The application needs the following environment variables to connect to Splunk Agent Observability:

| Variable | Description |
|----------|-------------|
| `SPLUNK_AO_O11Y_TOKEN` | The Splunk Observability Cloud access token |
| `SPLUNK_AO_REALM` | The Splunk Observability Cloud realm |
| `SPLUNK_AO_PROJECT` | The Splunk Agent Observability project name |
| `SPLUNK_AO_AGENT_STREAM` | The agent stream that traces are logged to |

Since the access token is sensitive, we'll store it in a Kubernetes **Secret**
(created from the `ACCESS_TOKEN` environment variable on your workshop instance):

``` bash
oc create secret generic splunk-ao-o11y-token \
  --from-literal=SPLUNK_AO_O11Y_TOKEN="$ACCESS_TOKEN"
```

The other values aren't sensitive, so we'll store them in a **ConfigMap**
(using the `REALM` and `INSTANCE` environment variables from your workshop instance):

``` bash
oc create configmap splunk-ao-config \
  --from-literal=SPLUNK_AO_REALM="$REALM" \
  --from-literal=SPLUNK_AO_PROJECT="$SPLUNK_AO_PROJECT" \
  --from-literal=SPLUNK_AO_AGENT_STREAM="$INSTANCE"
```

Confirm that both were created:

``` bash
oc get secret splunk-ao-o11y-token
oc get configmap splunk-ao-config
```

The Kubernetes manifest file then references them, so the values are passed
to the application as environment variables:

``` yaml
  env:
    - name: SPLUNK_AO_O11Y_TOKEN
      valueFrom:
        secretKeyRef:
          name: splunk-ao-o11y-token
          key: SPLUNK_AO_O11Y_TOKEN
  envFrom:
    - configMapRef:
        name: splunk-ao-config
```

OpenShift runs containers as a random non-root user without a home directory, so the manifest also
sets `SPLUNK_AO_HOME_DIR` to a writable location (the SDK creates a `.splunk` directory there):

``` yaml
  env:
    - name: SPLUNK_AO_HOME_DIR
      value: "/tmp/.splunk"
```

### Add the Splunk Agent Observability Span Processor

To export the traces to Splunk Agent Observability, we add the `SplunkAOSpanProcessor` to
the application. It automatically builds the OTLP headers and trace endpoint
from the environment variables we just defined, and registers a batch span processor that
exports the spans:

``` python
from opentelemetry import trace
from splunk_ao import otel

splunk_ao_span_processor = otel.SplunkAOSpanProcessor()
trace.get_tracer_provider().add_span_processor(splunk_ao_span_processor)
```

> [!NOTE]
> Rather than creating a new `TracerProvider`, we add the span processor to the one that
> `opentelemetry-instrument` already created. This ensures the spans from our LangChain
> instrumentation are sent to both Splunk Observability Cloud APM and Splunk Agent Observability.
