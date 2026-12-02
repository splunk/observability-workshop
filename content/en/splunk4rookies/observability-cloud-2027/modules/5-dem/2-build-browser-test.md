---
title: Build our browser test
linkTitle: 2. Build our browser test
weight: 2
time: 15 minutes
---

A **browser test** drives a real Google Chrome browser through a journey we write, from the locations we choose, on the schedule we set. In the Introduction module we reviewed a browser test somebody else had built. Now we build our own, for the checkout journey on our store website.

Steps and Transactions build Browser Tests:

- A **step** is one interaction — go to a URL, click something, or assert that something is there. Steps have names, and those names are what we read when a test fails.
- A **synthetic transaction** groups steps into parts of a workflow. Each transaction gets its own **duration**, **requests**, and **size** metrics, so we can say "checkout got slower" rather than just "the test got slower" for example.

{{% notice title="Everyone shares one shop" style="warning" %}}
Because we are all sharing the same Astronomy Shop app in this workshop, each of us will use our initials in the test name and custom properties to identify our own tests.
{{% /notice %}}

## Create the test

{{% exercise title="Create a new browser test" %}}

- From the main menu, select **Digital Experience**, then **Synthetic tests**.
- Select {{% button style="blue" %}}Create new test{{% /button %}} and choose **Browser test**.
- Set the configuration slider at the top of the page to **Advanced** to see all test configuration options such as authentication and custom headers. We will not need all of these for this exercise.
- In **Name**, enter:

  ```text
  [NAME OF WORKSHOP]-[YOUR INITIALS]-checkout
  ```

- In **Custom properties**, add two key-value pairs by typing the following and hitting ENTER after each:
  - `workshop:[NAME OF WORKSHOP]`
  - `owner:[YOUR INITIALS]`

![Browser test creation page with name and custom properties](../images/synth-create-test.webp)

{{% /exercise %}}

{{< notice tip >}}
Custom properties become dimensions on every metric the test produces, so later we can build one chart that covers every test tagged `workshop:[NAME OF WORKSHOP]` instead of editing the chart each time somebody adds a test.
{{< /notice >}}

## Add the steps and transactions

{{% exercise title="Script the checkout journey" %}}

- Click {{% button %}}Edit steps or synthetic transactions{{% /button %}}.
- Change the name of the first synthetic transaction to **Browse**.
- Add a second synthetic transaction and label it **Checkout**.
- Add the below steps to each transaction.

For every step that uses a selector, set **Selector type** to **CSS** and paste the value from the table into the **Selector path** field. Make sure to update the **Step name** label on the left; naming steps and transactions gives us clearer, more readable results.

| # | Transaction | Step name | Step type | Selector value | Wait for navigation |
| --- | --- | --- | --- | --- | --- |
| 1 | Browse | Homepage loads | **Go to URL** | `https://<YOUR SHOP URL>/` | — |
| 2 | Browse | Products load | **Assert element visible** | `[data-cy="product-card"]` | — |
| 3 | Browse | Select product | **Click element** | `[data-cy="product-card"]` | Yes |
| 4 | Browse | Product details | **Assert element visible** | `[data-cy="product-add-to-cart"]` | — |
| 5 | Checkout | Add to cart | **Click element** | `[data-cy="product-add-to-cart"]` | Yes |
| 6 | Checkout | Place order | **Click element** | `[data-cy="checkout-place-order"]` | Yes |
| 7 | Checkout | Confirm order | **Assert text present**, using **contains** | `confirmation email` | — |

{{< notice >}}
**Assert element visible** validates that the expected element is *visible* to the end user. If we only want to validate that an element or text is present in the DOM, we could use **Assert element/text present**.
{{< /notice >}}

Based on our tolerance for slowness, we can adjust the wait time for certain steps. For example, on steps 2 and 4, set **Wait up to** `500` ms.

![Step editor with Browse and Checkout transactions](../images/synth-steps.webp)

{{< notice tip >}}
There are several ways to write this test. For example, here we are matching a part of a text string we expect to be present when an order is confirmed; but if there is another element visible to the end user, or a different URL, we could use that to validate the transaction has completed instead. Play with the steps if you have extra time.
{{< /notice >}}

{{% /exercise %}}

### Best practices we're using

- **Name every step in plain language.** When this test fails at 03:00, the alert tells us *"Order confirmed"* failed. That is a sentence we can act on; `step 7` is not.
- **Group steps into transactions.** Without transactions we get one duration for the whole run. With them, we can tell a slow product page apart from a slow checkout.
- **Assert the end goal, not the click.** Step 6 only proves the button was clickable. Step 7 is the step that actually proves a customer got an order — which is why it is the step that will catch the `payment` service breaking.
- **Prefer stable selectors.** `[data-cy="product-card"]` is an attribute the developers put there deliberately. A dynamically generated class name like `.css-4t2fjl` changes the next time somebody rebuilds the front end, so if we use that our test fails due to its configuration instead of a real app issue.

See more best practices on Splunk Lantern's [Running Synthetic browser tests article](https://lantern.splunk.com/Observability_Use_Cases/Understand_Journeys/Running_Synthetic_browser_tests).

{{< notice tip >}}
The Astronomy Shop home page shows several products, and step 3 clicks the **first** element that matches the selector. That is intentional here: it keeps every run comparable. When we need a specific product, we use a **Go to URL** step against that product's URL instead.
{{< /notice >}}

## Validate steps

{{% exercise title="Try it before we trust it" %}}

- Click {{% button %}}Try now{{% /button %}} at the top of the page. The test runs immediately and shows us each step's result.
- Work through any step that reports an error. The usual cause is a selector typo, or a missing **Wait for navigation** on a step that changes the page. If we want to accept a slow app, increase the wait times.

{{< quiz question="Your Try now run failed at step 7. Is your test broken?" >}}
{{< quiz-option correct=true >}}No. If steps 1 through 6 passed, step 7 is catching the payment defect.{{< /quiz-option >}}
{{< quiz-option >}}Yes. A failed assertion always means the selector is wrong.{{< /quiz-option >}}
{{< quiz-option >}}Yes. Try now only fails when the test was not saved.{{< /quiz-option >}}
{{< quiz-feedback >}}
The Astronomy Shop is deliberately configured so that roughly half of all payment attempts fail, so about half of your runs will not reach an order confirmation. If steps 1 through 6 all pass and step 7 is the only failure, your test is working as designed — it is detecting a real defect. Run **Try now** again and you should see it pass roughly every other time.
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

## Configure how and where the test runs

{{% exercise title="Set locations, frequency, and retries" %}}
Click {{% button style="blue" %}}Return to test{{% /button %}} at the top of the page.
In the **Details** section:

- **Locations** — choose **one or two** public locations, ideally near us. More locations means more data, but in a shared workshop org it also means more noise for everyone.
- **Device** - leave as `Default Desktop`. If changing the device type, best practice is to re-capture the target elements with the appropriate viewport width as elements can change between screen sizes.
- **Frequency** — **5 minutes**. In real life, a critical journey like this would typically run every 1 to 5 minutes.
- **Auto retries** — leave **on**. A test that retries once before reporting a failure will not page us because of a single dropped packet or anomaly that's less likely to be affecting end users.
- **Round-robin scheduling** — leave **on**, so the test alternates between locations. Turning this off will test from every location at the same time.

In the **Security** section:

- Leave **TLS/SSL validation** at its default. If the instructor says the workshop shop uses a self-signed certificate, turn it **off** — otherwise every run fails on the certificate before it ever reaches the checkout.

Click {{% button style="blue" %}}Create{{% /button %}} at the bottom of the screen to create the Browser Test.

{{% /exercise %}}

{{% notice title="Try now vs. Run now" style="info" %}}
**Try now** runs are *temporary*: nothing is stored, no metrics are produced, and our uptime numbers are untouched. That is what makes it safe to use while we are still fixing selectors.

**Run now**, which we use in the next exercise, is *permanent*: results are stored, they count toward metrics and subscription usage, and they appear in the UI marked as **Manual**.
{{% /notice %}}

Learn more in [Set up a browser test](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/synthetic-monitoring/browser-tests-for-webpages/set-up-a-browser-test) and [Add synthetic transactions to your browser test](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/synthetic-monitoring/browser-tests-for-webpages/add-synthetic-transactions-to-your-browser-test).
