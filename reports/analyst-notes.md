# Analyst notes - step-by-step

## 1. Alert triage
An employee reported a message that attempts to impersonate support. The first decision is whether the message merits investigation, not whether an account is already compromised.

## 2. Preserve and inspect safely
The source is an inert, single-part text fixture. View with a text editor rather than a mail client; never activate a suspicious link. Run the PowerShell script to hash the original and extract evidence. A hash is a fingerprint of bytes; matching it helps verify that the exact copy has not changed. It does not independently prove where a message came from.

## 3. Header reading cheat sheet

| Header | Meaning | Lab finding |
|---|---|---|
| From | Visible claimed sender | Brand label doesn't match sender domain |
| Reply-To | Where a reply is directed | Different domain |
| Return-Path | Envelope/bounce address recorded on receipt | Same domain as visible sender |
| Received | Mail routing trace added by servers | Mock gateway observed documentation IP |
| Authentication-Results | Authentication status reported by a mail server | SPF fail, DKIM none, DMARC fail |
| Message-ID | Message identifier, useful for searching | phish-001 at reserved sender domain |
| Date | Sender-declared time | One minute before mock receipt |

Read Received headers from the bottom upward for a chronological view in multi-hop messages, but only trust hops established by infrastructure you control or otherwise trust.

## 4. Authentication in plain English

**SPF:** Is the sending server permitted to send for the envelope sender domain?

**DKIM:** Can a digital signature be verified against the signing domain's public key, indicating the signed portions haven't been altered?

**DMARC:** Did SPF or DKIM pass *and* align with the domain in the visible From field? One aligned passing mechanism is sufficient. DMARC also lets domain owners publish a requested policy. A failed DMARC result is different from knowing whether a receiver rejected or quarantined a message.

These are deliberately prewritten results in the sample, not performed checks.

## 5. URL and IOC inspection
Extract the string without visiting it. The hostname is `login-review[.]example`; the path is `/verify`. The URL is defanged by replacing dots with brackets and https with hxxps. This makes it less likely to be clicked unintentionally. An IOC is something that can support an investigation; it is not proof of compromise. Use the CSV as the evidence inventory.

## 6. Where additional tools would fit

| Tool | Real investigation use | Used in this lab? |
|---|---|---|
| VirusTotal | Check existing URL/domain/IP reputation subject to policy | No |
| URLScan.io | Review existing scan metadata or approved sandbox submission | No |
| MXToolbox | Interpret headers or check DNS records | No |
| CyberChef | Decode suspicious strings offline; not required for this unobfuscated sample | No |
| TryHackMe | Further practice in a controlled environment | No |
| PowerShell | Extract local evidence and produce repeatable reports | Yes |

Do not invent a vendor detection score. Public submission of an internal URL, attachment or email may disclose sensitive data.

## 7. Final assessment
Multiple signals jointly support a simulated credential-phishing verdict. High priority does not mean the employee actually submitted credentials. The correct operational next step is to assess scope and interaction, and escalate based on the evidence.
