---
title: Add the Splunk Agent Observability SDK and Configuration
linkTitle: 1. Add the Splunk Agent Observability SDK
weight: 1
time: 3 minutes
---


First, add the Splunk Agent Observability SDK to the Python application. Then, add configuration
so that the SDK knows *where* to send traces.

{{< exercise title="Add the SDK and configuration" >}}

{{< step title="Add the Splunk Agent Observability package" >}}

If you open the `~/workshop/healthcare-assistant/2-app-with-instrumentation/requirements.txt` 
file, you'll see that this package has already been added: 

````
splunk-ao
````

{{< /step >}}

{{< step title="Create an API key" >}}

To send traces to Splunk Agent Observability, you'll need to create an API key. 

Login to the console (https://console.multitenant.sao.splunkcloud.com/workshop) using 
your email address and password. 

Click on your username at the top-right, and select **API keys** from the menu: 

![Splunk Agent Observability Settings](../../images/sao-settings.webp)

Then click the **Create new key** button to create a new API key: 

![Splunk Agent Observability API Keys](../../images/sao-api-keys.webp)

Then enter a name for the key, such as `my-workshop-key` and click **Create**: 

![Splunk Agent Observability Create API Key](../../images/sao-create-api-key.webp)

Copy the API key provided by Splunk Agent Observability and put it in a safe place, 
as you won't be able to see it again. 

{{< /step >}}


{{< step title="Set the API Key" >}}

Using the terminal for your EC2 instance, set an environment variable for your 
API key by adding your key to the following command and then executing it: 

```bash
export SPLUNK_AO_API_KEY=your_api_key
```

{{< /step >}}

{{< step title="Create a Kubernetes Secret" >}}

Run the following command to create a Kubernetes secret, which stores the 
Splunk Agent Observability API key: 

```bash
kubectl create secret generic splunk-ao-secret \
  --from-literal=SPLUNK_AO_API_KEY="$SPLUNK_AO_API_KEY"
```

{{< /step >}}

{{< step title="Create a Config Map" >}}

Run the following command to create a Kubernetes config map, which the application will use to
determine how to send traces to Splunk Agent Observability: 

```bash
kubectl create configmap splunk-ao-config \
  --from-literal=SPLUNK_AO_CONSOLE_URL="$SPLUNK_AO_CONSOLE_URL" \
  --from-literal=SPLUNK_AO_PROJECT="$SPLUNK_AO_PROJECT" \
  --from-literal=SPLUNK_AO_AGENT_STREAM="$INSTANCE"
```

{{% notice title="Project and agent stream" style="info" %}}

`SPLUNK_AO_PROJECT` and `SPLUNK_AO_AGENT_STREAM` decide where your traces appear in the Splunk Agent Observability
console. If you leave them blank, the SDK falls back to a project and agent stream both named
`default`. 

{{% /notice %}}

{{< /step >}}


{{< /exercise >}}

{{< checkpoint title="Knowledge Check" >}}

If you remove `SPLUNK_AO_PROJECT` and `SPLUNK_AO_AGENT_STREAM` from the `splunk-ao-config` config map, where will
your traces show up?

{{< details summary="Click here to see the answer" >}}
In a project named `default` and an agent stream named `default`. With those keys empty,
`setup_env.py` exports empty `SPLUNK_AO_PROJECT` / `SPLUNK_AO_AGENT_STREAM` values, and the Splunk AO
SDK falls back to its built-in `default` project and `default` agent stream.
{{< /details >}}
