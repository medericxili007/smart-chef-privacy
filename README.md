# Smart Chef Privacy Site (GitHub Pages)

This folder contains a static `index.html` that you can deploy with **GitHub Pages** to provide a public Privacy Policy URL for Google Play Console.

## 1. Create GitHub Repository

1. Go to https://github.com/new
2. Repository name: `smart-chef-privacy` (or any name you like)
3. Set to **Public**
4. Click **Create repository**

## 2. Push Files (PowerShell)

```powershell
# Navigate to folder
cd "c:\Users\Admin\Desktop\app test build\Nouveau dossier (2)\privacy-site"

# Initialize repo
git init

# Add README and index.html
git add .

# Commit
git commit -m "Add privacy policy"

# Add remote (replace YOUR_USERNAME)
git remote add origin https://github.com/YOUR_USERNAME/smart-chef-privacy.git

# Push
git branch -M main
git push -u origin main
```

If you don't have Git installed: https://git-scm.com/downloads

## 3. Enable GitHub Pages

1. Open the repo on GitHub
2. Go to **Settings** → **Pages** (left sidebar)
3. Under **"Build and deployment"** choose:
   - Source: **Deploy from a branch**
   - Branch: **main** / **root** (/) directory
4. Click **Save**
5. Wait ~1 minute

## 4. Get the Public URL
Your site will be available at:
```
https://YOUR_USERNAME.github.io/smart-chef-privacy/
```
Use that URL in Google Play Console for the **Privacy Policy** field.

## 5. Updating Later
Just edit `index.html`, commit, and push again:
```powershell
git add index.html
git commit -m "Update policy"
git push
```
Changes auto-deploy.

### French Version
A French translation is available at `fr/index.html`. Deploy automatically with the same Pages settings. The public URL will be:

```
https://YOUR_USERNAME.github.io/smart-chef-privacy/fr/
```

Add this secondary link in Play Console if you localize your store listing in French.

## 6. Optional: Custom Domain
You can add a `CNAME` file and configure DNS to point a custom domain.

## 7. Troubleshooting
- 404 after enabling Pages? Wait a few minutes and hard-refresh.
- Wrong branch? Ensure `main` is selected.
- Styling issues? Open DevTools and check for console errors.

## 8. Play Console Usage
Paste the URL into:
- App content → Privacy Policy
- Data Safety form (if requested)

## 9. Security Notes
This page is static. No data is collected here. Actual data practices are governed by the app as described.

---
Need to internationalize? Duplicate `index.html` as `fr/index.html` and enable a language switcher.
