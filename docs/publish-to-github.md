# Publish this project to GitHub

1. Extract the ZIP into a local folder.
2. Open PowerShell 7 in the extracted repository root. Run:
   - `pwsh -NoProfile -File ./scripts/Analyze-Phishing.ps1`
   - `pwsh -NoProfile -File ./scripts/Test-Analysis.ps1`
3. Review the case, source email, output and CSV. Complete the independent challenge in the interview guide.
4. Sign in to GitHub and create a repository named `SOC-Phishing-Email-Investigation`.
5. Suggested description: "Simulated Tier 1 SOC phishing investigation: email header analysis, IOC extraction, evidence preservation and incident reporting."
6. If uploading via the web interface, choose **Add file > Upload files** and upload the contents of the extracted repository (not the ZIP). Preserve the folders and ensure README.md is at the repository root.
7. Commit the files with a message such as "Add simulated phishing investigation lab and evidence".
8. Verify the README displays and the links and image work. Make the repository public only if you are comfortable sharing it. No real emails or credentials belong in the project.
9. Pin the repository on your GitHub profile and add its link to your resume or LinkedIn project entry.

Keep the training/AI-assisted disclosure. Add a dated reflection explaining what you personally reproduced, learned and changed. Do not represent the sample as an actual employer's incident.
