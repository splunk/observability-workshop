---
title: 9. AI Assisted Breaking Changes
weight: 9
---

## Validate Changes Before Prod Rollout

Before changing or upgrading production dependencies, it's critical to know about the risk of applying the recommended fix and what validation steps are essential to ensure that production workloads are not impacted by these changes.

We will use the Ai Assistant for this exercise.

{{% exercise title="Using AI Assistant" %}}
1. Stay in the **Libraries** view and click the **Assistant** icon - this may appear as a star in some realms.
2. Click on the **`create new chat`** icon to clear any previous sessions.
3. Ensure that the 'use page context` toggle is ON.
![Ai Assistant Select tab](../images/09-aia-sel.webp)

4. Enter this Prompt and click Send message : 
`What are the three most useful validation checks for this service, given CVE-2017-5638 and struts2-core:2.3.12?`
![Ai Assistant Select tab](../images/09-aia-prompt.webp)

5. We now have some recommended steps that the Ai Assistant has provided as a guideline for implementing appropriate validation steps.
![Ai Assistant Select tab](../images/09-aia-response.webp)

6. Click the `x` at the top ot the window to close the Ai Assistant.
{{% /exercise %}}

> [!NOTE] 
> - The Breaking-change assessments are AI-generated from model knowledge. 
> - They are not grounded in live release notes, changelogs, package registries, or source code and therefore not a substitute for appropriate processes and documentation. 


