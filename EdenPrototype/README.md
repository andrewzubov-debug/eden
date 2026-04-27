# EdenFantasys MVP Prototype

High-fidelity mobile/desktop navigation prototype for EdenFantasys 2026.

## Deployment Instructions

### Option 1: Vercel (Recommended)
1. Go to [vercel.com](https://vercel.com).
2. Drag and drop the `EdenPrototype` folder onto the deployment dashboard.
3. Your site will be live in seconds with a shareable URL.

### Option 2: GitHub Pages
1. Create a new repository on GitHub.
2. Push the files:
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   git remote add origin YOUR_REPO_URL
   git push -u origin main
   ```
3. Enable GitHub Pages in Repository Settings -> Pages.

## Viewing Mobile Version
To view the mobile-simulated version directly from your phone or desktop:
Append `?view=mobile` to the URL.
Example: `https://your-site.vercel.app/?view=mobile`

## Features
- Multi-level fixed footer navigation.
- Desktop "Collections" pillar synchronization.
- Progress bar with global click-to-close listener.
- Dark and Pearl (iridescent) themes.
