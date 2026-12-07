KEEPSAKE — GITHUB PAGES + SUPABASE PACKAGE

FILES
- index.html: the website entry page. Keep this at the repository ROOT.
- supabase_setup.sql: run once in Supabase SQL Editor to create the database table, security policies and private file bucket.
- .nojekyll: tells GitHub Pages not to process the site with Jekyll.

GITHUB UPLOAD
1. Download and extract this ZIP on your computer.
2. Open your GitHub repository: patelkapil1987-ship-it/keepsake.
3. Open the main branch repository file list.
4. Choose Add file -> Upload files.
5. Upload the CONTENTS of the extracted folder (index.html, supabase_setup.sql, README_SETUP.txt and .nojekyll), not the outer folder itself.
6. If GitHub asks whether to replace index.html, choose to replace it.
7. Commit changes to the main branch.
8. Open Settings -> Pages. Set Build and deployment to Deploy from a branch, branch main, folder /(root), then Save.
9. Open Actions and wait until the latest Pages build is green. Then open the published site and hard-refresh (Cmd+Shift+R on Mac).

SUPABASE SETUP FOR MULTI-DEVICE SYNC
1. In Supabase, open SQL Editor -> New query.
2. Open supabase_setup.sql from this package, copy all its contents into the SQL editor, and click Run.
3. Open Project Settings -> API Keys (or API).
4. Copy the Project URL and the public publishable key (or legacy anon key).
5. NEVER put the secret key or service_role key in index.html.
6. On the hosted Keepsake website, enter the Project URL and public key in the Supabase setup fields and click Save Supabase settings.
7. Create an account with email and password, then sign in. Repeat the URL/key setup and sign in with the same account on each device.

SUPABASE AUTH URLS
In Supabase Authentication -> URL Configuration, set Site URL to:
https://patelkapil1987-ship-it.github.io/keepsake/
Add that exact URL to the Redirect URLs list as well.

IMPORTANT
- The app must be served over HTTPS (GitHub Pages does this).
- Multi-device sync only works after the SQL script is run and the app is configured with the correct Supabase Project URL and public key.
- Keep a JSON backup from the app's Backup & Restore page.
