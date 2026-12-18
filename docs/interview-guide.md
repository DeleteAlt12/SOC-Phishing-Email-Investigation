# Interview preparation

Before using this project in an application, extract the archive, run both scripts, and explain the report in your own words. The initial project was AI-assisted; do not present it as a real SOC case or claim tool use you did not perform.

## 60-second walkthrough (adapt after personally reproducing)

"I worked through a simulated phishing investigation using a synthetic email. I inspected the message headers, compared the visible sender, reply address and destination, and interpreted sample SPF, DKIM and DMARC results. I reproduced the offline PowerShell analysis to extract and defang indicators, preserve a SHA-256 hash and create an evidence inventory. The exercise supports an attempted credential-phishing verdict, but not a confirmed breach. I documented how I would quarantine the email, search for additional recipients, and check for user interaction before escalating account response."

## Questions to be able to answer

1. **What was the first red flag?** The sender's name claims Microsoft IT support, but the actual address uses an unrelated reserved training domain.
2. **What is SPF?** It checks whether the sending source is authorized to use the SMTP envelope sender domain (or HELO identity in relevant cases).
3. **What is DKIM?** A cryptographic signature that allows the receiver to verify signed content and a signing domain.
4. **What is DMARC?** It requires an aligned passing SPF or DKIM result relative to the visible From domain and communicates a domain's requested handling policy.
5. **Does a DMARC pass mean the email is safe?** No. An attacker can authenticate their own domain; context still matters.
6. **What is an IOC?** A clue such as a domain, IP, email address, URL or file hash that can support correlation.
7. **Why defang the URL?** To reduce accidental activation while preserving a searchable representation.
8. **Did you use VirusTotal or URLScan?** No. This offline exercise uses reserved placeholders. For a real case, follow policy before querying or submitting data.
9. **Why hash the email?** To identify the exact bytes and help verify integrity.
10. **Did the user get compromised?** Unknown. The scenario provides no click, credential or sign-in evidence.
11. **What would you do if the user clicked?** Check whether credentials were submitted or downloads occurred, consult endpoint/proxy/identity logs, and escalate as indicated.
12. **Where is your evidence?** The EML, generated text output, CSV, evidence image and incident report.
13. **How would you find similar emails?** Search mail telemetry for message ID, sender, subject and destination; validate results before remediation.
14. **What does your script not do?** It does not perform real DNS/authentication, parse arbitrary MIME attachments, validate a URL's reputation, or make a verdict about any real sender.

## Resume bullet (only after completing your own reproduction)

- Reproduced a simulated phishing investigation using PowerShell to inspect email headers, extract seven defanged indicator entries, record SHA-256 evidence integrity, assess SPF/DKIM/DMARC results, and document triage and response recommendations.

## Independent challenge
Change the input to a *new fictional training email* with a different reserved sender and destination. Run the parser to a separate output folder, interpret its results, and write your own conclusion. Do not change the original fixture or its evidence. Explain when a reply-to mismatch or authentication failure might be legitimate.
