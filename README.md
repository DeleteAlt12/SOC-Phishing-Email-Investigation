# SOC Phishing Email Investigation

**Case:** PHISH-001 | **Scenario:** Credential phishing | **Disposition:** True positive (simulation) | **Priority:** High

## Executive summary

This portfolio lab models a Tier 1 SOC analyst investigating an employee-reported email impersonating Microsoft IT support. The message threatens account suspension and directs the recipient to an unrecognized account-verification domain. The supplied mail gateway records show failed SPF and DMARC checks and no DKIM signature. Static analysis identified indicators associated with the message and its requested destination.

**Outcome:** High-confidence suspicious email consistent with attempted credential harvesting. Credential theft, delivery to additional recipients, user clicks, and account compromise were **not** established. Containment actions are proposed, not performed.

> Training disclosure: This is a fictional, AI-assisted portfolio case, not a real incident or a record of professional SOC employment. All addresses and headers are synthetic. The included PowerShell analysis runs locally on the sample. No live URL, reputation service, or mailbox was accessed.

## Objectives

- Triage an employee-reported phishing alert.
- Review sender identity, mail routing and authentication evidence.
- Extract and defang potential indicators of compromise (IOCs).
- Assess severity, confidence, likely intent and unknowns.
- Document containment, escalation and recovery recommendations.

## Lab environment

| Component | Use |
|---|---|
| PowerShell 7 | Offline header extraction and IOC inventory |
| SHA-256 / Get-FileHash | Record integrity of the original sample |
| Markdown | Incident reporting and investigation notes |
| CSV | Portable IOC inventory |
| GitHub | Version-controlled portfolio publication |

## Investigation workflow

1. **Preserve evidence:** retain the original message file and calculate its SHA-256.
2. **Triage:** identify urgency, impersonation and the credential request.
3. **Analyze headers:** compare From, Reply-To, Return-Path and the simulated gateway's authentication results.
4. **Inspect destination:** extract the URL as text only, identify the hostname and defang it.
5. **Assess:** correlate all findings rather than relying on one indicator.
6. **Recommend:** quarantine the message, search for matching messages, and check user interaction before deciding whether account response is necessary.

## Findings at a glance

| Observation | Interpretation |
|---|---|
| Display name claims Microsoft IT support; sender uses account-verification[.]example | Brand impersonation |
| Different Reply-To domain | Replies may be routed separately; suspicious in context |
| SPF fail; DKIM none; DMARC fail (mock gateway verdicts) | No authenticated aligned identity established |
| 30-minute deadline and credential verification request | Pressure to bypass normal verification |
| Destination login-review[.]example | Unrecognized host; consistent with a credential phishing lure |
| No attachment in supplied text message | Link-based scenario, not attachment-based |

## Evidence and deliverables

| File | Description |
|---|---|
| [Original simulated email](evidence/sample-email.eml) | Synthetic headers and inert training destination |
| [Analysis output](evidence/analysis-output.txt) | Actual output from the local analysis script |
| [Evidence visualization](evidence/analysis-output.png) | Rendered image of the actual output; not a third-party tool screenshot |
| [IOC inventory](evidence/iocs.csv) | Extracted, defanged message-related indicators |
| [Investigation report](reports/incident-report.md) | Detailed timeline, findings, severity and response plan |
| [Analyst notes](reports/analyst-notes.md) | Step-by-step explanations of headers, authentication and reputation research |
| [Interview guide](docs/interview-guide.md) | Concepts, questions and honest answer examples |
| [Publication guide](docs/publish-to-github.md) | GitHub upload and independent practice instructions |
| [References](docs/references.md) | Technical background and additional learning |
| [Analysis script](scripts/Analyze-Phishing.ps1) | Reproducible offline analysis |
| [Verification script](scripts/Test-Analysis.ps1) | Checks expected findings and evidence integrity |
| [Verification output](evidence/verification-output.txt) | Bundled run: 10/10 checks passed |

![Rendered local evidence](evidence/analysis-output.png)

## Reproduce the analysis

From the repository root in PowerShell 7:

```powershell
pwsh -NoProfile -File ./scripts/Analyze-Phishing.ps1
pwsh -NoProfile -File ./scripts/Test-Analysis.ps1
```

The script reads the provided plain-text .eml, extracts selected headers and a URL, prints a SHA-256 digest, and writes a text report and CSV to the evidence folder. It does not send messages, open links, query DNS or contact external services. It is deliberately small and designed for this lab's single-part sample, not a production MIME parser. The evidence visualization represents the bundled run; it is not regenerated by this command.

## Conclusion

The simulated alert is a true positive for attempted phishing, not a confirmed breach. The best next steps are message containment, scope assessment and checking whether the recipient interacted with the lure. Any actions against the account should depend on those findings.

## Skills demonstrated by the exercise

Email security, alert triage, header interpretation, IOC handling, evidence preservation, incident documentation, PowerShell and least-impact response planning. Work through the interview guide and rerun the lab before describing these skills as your own.
