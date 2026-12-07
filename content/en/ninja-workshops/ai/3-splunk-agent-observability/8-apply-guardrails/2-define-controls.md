---
title: Define Controls in the Console
linkTitle: 2. Define Controls in the Console
weight: 2
time: 7 minutes
---

The app now *registers* its controllable steps, but it's the Splunk Agent Observability console where you
*define the rules*: which steps are governed, what condition triggers them, and whether a
match should block or steer.

{{< exercise title="Define controls in Splunk Agent Observability" >}}

{{< step title="Open the Controls tab" >}}

In your browser, go to the Splunk Agent Observability console at `https://console.multitenant.sao.splunkcloud.com`
and **`workshop`** org. 

Open the same project and agent stream as before.

Then click on the **Controls** tab.

![Log Stream Controls](../../images/galileo-log-stream-controls.webp?width=750px)

{{< /step >}}

{{< step title="Browse and add controls to your agent" >}}

Click the `Add control` button to add a control to your agent stream. 
You'll be presented with a list of controls to clone and attach to your agent stream, 
as well as the option to create a new control. 

![Log Stream Add Controls](../../images/galileo-log-stream-add-controls.webp?width=750px)

{{< /step >}}

{{< step title="Add the Block Harmful SQL Control" >}}

Next, let's add an existing control called `Block-harmful-sql` to our agent stream. 
To do this, click the `Clone and attach` button beside the `Block-harmful-sql` control: 

![Create a blocking control](../../images/galileo-agent-control-block.webp?width=750px)

Click on the control name to see the details of the control: 

![Block Control Details](../../images/galileo-block-control-details.webp?width=750px)

This control is used to detect and block any `DELETE` SQL operations. It's executed 
**before** the associated tool call, to prevent the agent from deleting patient 
records at run time.

Click `Discard Edits` to return to the list of controls for your agent stream. 

{{< /step >}}

{{< step title="Create a control that steers the LLM" >}}

Let's add a second control targeting the **Healthcare Assistant** LLM step that **steers** the
response, for example to keep answers within healthcare scope or to enforce a disclaimer.

To do this, click on the `Add control` button and then click `Clone and attach` beside the 
`steer-output-pii-v2` control.

Click on the control name to see the details of the control:

![Steer Control Details](../../images/galileo-steer-control-details.webp?width=750px)

This control runs **after** LLM calls, and when a phone number or address are detected in the LLM response, 
the agent is "steered" towards removing these fields from the final response. 

Click `Discard Edits` to return to the list of controls for your agent stream.

{{< /step >}}

{{< /exercise >}}
