---
name: zc-review
description: Review a software delivery and its report, check crowdtest tool-use rounds, run the project, reproduce issues, score it, and retain evidence. Use for repository archives, extracted projects, delivery-report comparisons, and crowdtest evaluations.
disable-model-invocation: true
---

# Software Delivery Review

## 1. Identify the project and acceptance threshold

Start with the archive or project directory the user supplied. Locate the task requirements, external delivery report, report inside the archive, and self-test records. When both the archive and an extracted directory are available, verify that they represent the same delivery.

If the task requires at least 400 rounds before acceptance, use the ATIF tool-use round count for the current model run. Distinguish tool-use rounds, individual tool calls, and execution steps. For ordinary local reviews, follow the scope the user specified.

- **Below 400 rounds:** Review the original task, delivery report, and execution trace. Draft one useful, verifiable follow-up that the user can send to the model. State what to complete, how to verify it, and which deliverables to update. Recheck the same run after the model completes the follow-up. Start formal testing, scoring, and reporting after the threshold is met.
- **Exactly 400 rounds or more:** Start formal acceptance using the latest archive and report from the final round.
- **Round count unavailable:** Flag the count for confirmation. For tasks with a 400-round threshold, confirm it has been met before formal acceptance.

Keep follow-up requests within the original task. For example: “Using a fresh database, record an observation offline, reconnect and replay it, then verify it in history. Retain page or API evidence for each step and update the delivery report and archive.”

## 2. Test in isolation

Read the project instructions and bundled tests. Confirm how to launch the project and which dependency versions it uses. Reuse the local `api_test` environment when suitable. Use an isolated copy, test data, and a dedicated port. Record the system, dependencies, key commands, and process IDs. After collecting evidence, stop only the services started for this review.

Exercise the normal entry points. Test the main flows first, then important failure scenarios. Record bundled test results separately from browser and API acceptance results. Reproduce failures where possible and retain positive or negative controls when available.

Describe findings according to the available evidence:

- **Reproduced defect:** State the conditions, observed behavior, and impact. For intermittent defects, record both failures and successful controls.
- **Confirmed missing or partial feature:** Check the task requirements, delivery claims, and available entry points. Describe the gap supported by evidence.
- **Disclosed unfinished work:** Record what the delivery report explicitly identifies as incomplete.
- **Unverified work:** State the real devices, external accounts, services, or other conditions still needed for verification. Describe interruptions and stopping points based on available records.
- **Report discrepancy:** Quote the relevant text and compare it with the observed result and test conditions. Distinguish documentation errors, environment differences, and product defects.

## 3. Organize local deliverables

Place the review files at the project root unless the user specifies another location:

    产物质量/
      产物质量.md
      Numbered evidence screenshots
      证据/
    产出物反馈/
      产出物反馈.md
      运行截图/
      问题截图/
      交付报告差异截图/

**产物质量** lists confirmed defects and discrepancies item by item, emphasizing the conditions, observed behavior, and impact. Keep relevant technical identifiers. Collect reproduction steps, API responses, logs, and screenshot provenance in the evidence folder. Add remediation suggestions separately when requested.

**问题截图** uses the same item numbers as `产物质量`. Include at least one evidence image per item. Use suffixes such as `05a` and `05b` for multiple images. Evidence can include a real failure screenshot, API response, terminal output, or file comparison. Verify that each image supports the written finding.

**运行截图** contains genuine captures of the running project. Inventory actual pages or routes and include important result states such as saved records, generated reports, exports, or successful restoration. Record whether a browser or a real device was used. For projects without a frontend, retain readable operational output, terminal evidence, or API results.

**交付报告差异截图** uses the same discrepancy numbers as the feedback document. Each image presents the original claim, the observed result, and any necessary control. Check the environment, input, and positive or negative labels.

**产出物反馈** opens with an integer score and its main rationale, followed by functional acceptance results, report discrepancies, disclosed unfinished work, and unverified scope. Base the score on core functionality, defect impact, data consistency, and fulfillment of delivery claims. Apply the platform rubric when one is provided.

## 4. Write a platform execution-process evaluation when requested

Read the ATIF trace to describe how the model divided the work, recovered from failures, tested the result, and whether it fixed findings or repackaged the project after code review. Attribute platform records, model-reported results, and local acceptance findings separately. If the user requests a short review, provide a conversational paragraph ready to paste, around 200 Chinese characters when writing in Chinese.

Check attachments, draft saving, and final submission separately. Perform each platform action after obtaining the applicable authorization.

## 5. Verify before handoff

- Every confirmed issue has numbered evidence that matches its description and original record.
- Every discrepancy traces to the original report and observed results, with correctly labeled controls.
- Runtime captures cover the actual interface and important result states.
- The score, issue count, screenshot count, file locations, and unverified scope are clear.
