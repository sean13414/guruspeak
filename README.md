# GuruSpeak (`గురు స్పీక్`) — Standalone Web App & PWA

**Spoken English for Telugu-speaking K–12 teachers.**
Works **100% offline** in any modern browser and can be installed like a native app on **Android, iPhone, iPad, Windows, Mac, and Linux**.

---

## Option 1: Open Offline Immediately (No Setup)
Just double-click **`index.html`** (or share it over WhatsApp, email, Google Drive, or USB).
- Zero internet required
- Zero installation or server required
- All 75 classroom phrases, 18 daily classes (including Tenses, Questioning & Conjunctions), 6 role-plays, and 20 Telugu→English grammar fixes are built right inside `index.html`
- Defaults to a natural **female English voice** (adjustable in Settings)

---

## Option 2: Install on Any Phone or Computer (PWA)
Host this folder on any free **HTTPS** site so browsers offer **Install App / Add to Home Screen**:

### Fastest: Netlify Drop (1 minute, no Git)
1. Go to https://app.netlify.com/drop
2. Drag and drop this **`GuruSpeak-Web`** folder (or `GuruSpeak-Web.zip`)
3. Open the HTTPS link on your phone:
   - **Android Chrome / Edge:** Tap **Install App** on the Home screen (or menu → *Install app*)
   - **iPhone / iPad Safari:** Tap **Share → Add to Home Screen**

### Free Permanent Link: GitHub Pages
A ready-to-use GitHub Actions workflow is included in `.github/workflows/deploy-pages.yml`.
1. Create a new empty repository on GitHub (e.g. `guruspeak-web`)
2. Run:
   ```powershell
   .\deploy-github-pages.ps1 -RepoUrl "https://github.com/YOUR_USERNAME/guruspeak-web.git"
   ```
3. In your GitHub repo go to **Settings → Pages → Build and deployment → Source: GitHub Actions**
4. Your app will go live at `https://YOUR_USERNAME.github.io/guruspeak-web/`

---

## Optional: Enable Live Gemini AI Coach
1. Open GuruSpeak and tap the **Settings (gear)** icon on the Home screen
2. Paste your Gemini API key (from Google AI Studio)
3. Tap **Save Settings**

Without a key, GuruSpeak still works offline with 20 built-in Telugu→English classroom grammar fixes and guided replies. Your API key and progress stay strictly in your browser (`localStorage`).

## Backup Progress
Open **Settings → Export JSON** to save your XP, streaks, bookmarks, and completed lessons, and **Import JSON** on any other phone or PC.
