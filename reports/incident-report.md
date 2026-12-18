# Incident investigation report - PHISH-001

| Field | Assessment |
|---|---|
| Classification | Attempted credential phishing (simulated) |
| Disposition | True positive for attempted phishing in the exercise |
| Severity / handling priority | High - credential theft could enable account takeover; no compromise confirmed |
| Confidence | High for phishing intent; unknown for impact |
| Affected asset | Fictional employee mailbox |
| Case state | Analysis complete; simulated response recommendations pending |
| Evidence | [Source email](../evidence/sample-email.eml), [output and hash](../evidence/analysis-output.txt), [IOC inventory](../evidence/iocs.csv) |

## 1. Summary

An employee-reported email claims to come from Microsoft IT support and demands that the recipient verify their credentials within 30 minutes. It points to an unrelated verification domain. Simulated gateway authentication findings, sender inconsistencies and social engineering cues collectively support a phishing verdict.

## 2. Scope and limits

Only one fictional email is available. No real mailbox, endpoint, web proxy, identity logs, DNS records or reputation services were accessed. The email contains no attachment. The destination was not visited. All identifiers are documentation placeholders. Therefore the case does not establish successful delivery, additional recipients, clicks, credential submission, sign-ins or data loss.

## 3. Scenario timeline (UTC)

| Time | Event | Basis |
|---|---|---|
| 2026-12-18 14:01 | Message declares send time | Synthetic Date header; sender-supplied and not independently trusted |
| 2026-12-18 14:02 | Mock gateway records receipt | Synthetic Received header |
| After receipt, time unspecified | Employee reports suspicious email | Scenario assumption |
| Lab analysis | Original preserved; header fields, URL and IOCs extracted locally | Actual bundled script output |

No real-world operational timestamps are asserted.

## 4. Technical analysis

### Sender and routing

- Visible From: `Microsoft IT Support <support[@]account-verification[.]example>`. The name suggests a trusted provider but the domain is unrelated.
- Reply-To: `helpdesk[@]reply-center[.]example`. It changes the reply destination.
- Return-Path: `bounce[@]account-verification[.]example`. It represents the simulated envelope/bounce address, not where the user necessarily replies.
- Received: mock gateway shows source `192[.]0[.]2[.]44`. This is a reserved documentation address, not attributable to a real threat actor.

### Authentication

| Check | Mock result | Interpretation |
|---|---|---|
| SPF | fail | The sample says sending source was not authorized for the envelope sender domain |
| DKIM | none | No signature result establishing signed-message integrity or signing domain |
| DMARC | fail | Neither a passing aligned SPF nor a passing aligned DKIM path was established |

The authentication values were deliberately provided as training evidence; the script parsed them rather than validating live DNS or signatures. In real cases trust the receiving organization's authentication headers, not arbitrary headers supplied by an untrusted sender. Auth failures can arise from legitimate forwarding or misconfiguration, so they do not prove phishing alone. Passing authentication would not make a message automatically safe either.

### Content and destination

The message uses brand impersonation, a generic greeting, a deadline and a credential-verification request. The URL is `hxxps://login-review[.]example/verify`. It is unrelated to the displayed sender domain and the claimed brand; no page was opened. HTTPS is not proof that a site is trustworthy.

### Threat intelligence

No external enrichment was run. The domain suffix and IP are reserved for documentation, so any real-world reputation verdict would be misleading. An actual investigation could use approved internal reputation sources and, subject to privacy policy, VirusTotal or URLScan.io for passive checks. Avoid sending private content or token-bearing URLs to public services.

## 5. Decision and potential impact

**True positive (simulation)**, consistent with attempted credential harvesting. The possible objective is account takeover, but attacker identity, operational infrastructure and successful outcome are unverified. If credentials were submitted, downstream impact could include unauthorized email access, sensitive data exposure or further impersonation.

## 6. Response recommendations - not executed

| Priority | Action | Why |
|---|---|---|
| Immediate | Preserve the original email and report metadata; quarantine/remove the matching message using approved controls | Protect users and retain evidence |
| Immediate | Search for matching sender, subject, Message-ID and destination across mail logs | Determine scope, without assuming other recipients |
| Immediate | Ask the reporter whether they clicked or submitted data; check proxy/EDR and sign-in logs | Establish exposure before declaring compromise |
| Conditional | If credential submission or suspicious access is found, follow authorized identity response procedures: revoke sessions, reset credentials, review MFA and account activity | Contain potential account takeover |
| Conditional | Add verified malicious indicators to approved mail/web controls, after checking for collateral effects | Limit repeat activity; do not block these fictional placeholders in production |
| Follow-up | Record disposition, evidence, timestamps and escalation; reinforce the official phishing reporting process | Improve detection and response |

Escalate promptly if credential entry, privileged account exposure, unauthorized sign-ins, unusual inbox rules or evidence of wider delivery is found. Close only after scope, interaction and remediation are documented per organizational procedures.

## 7. Lessons and improvements

- Authentication checks describe different identities and must be interpreted together.
- A domain discrepancy is a clue, not proof by itself.
- Distinguish observed evidence from probable attacker intent and confirmed impact.
- Preserve the raw message and hash before editing or defanging indicators.
- Static analysis is sufficient for this exercise; a production incident needs trusted mail and identity telemetry.
