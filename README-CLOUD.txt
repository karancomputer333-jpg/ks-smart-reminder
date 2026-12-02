KS SMART REMINDER — CLOUD SYNC EDITION

IMPORTANT: This is an installable Progressive Web App (PWA). It must be hosted on HTTPS before it can be installed as an app. Opening index.html directly is only for preview.

1) CREATE FREE SUPABASE PROJECT
- Visit https://supabase.com and create a project.
- Open SQL Editor > New query.
- Copy all contents of SUPABASE-SETUP.sql, paste, and Run.
- Open Project Settings > API (or Connect/API keys).
- Copy Project URL and anon/public key. NEVER use service_role/secret key.

2) HOST APP ON HTTPS (GitHub Pages)
- Create a GitHub repository named ks-smart-reminder.
- Upload every file in this ZIP into the repository root.
- Repository Settings > Pages > Deploy from a branch > main > /(root) > Save.
- When published, open https://YOUR-GITHUB-USERNAME.github.io/ks-smart-reminder/ (replace username).

3) CONNECT THE FIRST DEVICE
- Open the HTTPS link in Chrome/Edge.
- In Cloud Sync, enter Supabase Project URL and anon/public key; press Cloud Settings Save.
- Enter email and password (minimum 6 characters), press Create Account.
- If confirmation is enabled, confirm via email, then Login.

4) CONNECT THE SECOND DEVICE
- Open the same HTTPS link on phone or other PC.
- Enter the same Project URL and anon/public key.
- Login with the SAME email/password. The list polls Cloud about every 12 seconds while app is open.

Data remains locally saved and is synced to a private per-user Cloud row protected by Supabase Row Level Security. When first connecting a device with local data and cloud data already present, choose whether to download cloud data or upload local data.

LIMITATIONS: This version uses periodic cloud snapshot sync, not instant realtime collaboration. It does not guarantee notifications when the app is fully closed; reliable closed-app push reminders need a separate push service. Free provider plans/limits can change. Do not put Aadhaar/PAN scans, passwords, or sensitive identity data in notes.
