# COMPLETE DEPLOYMENT GUIDE
## From Zero to Live Tools in Under 2 Hours

---

## STEP 1: Deploy n8n on Railway (Free) — 30 minutes

### What you need:
- GitHub account (free at github.com)
- Railway account (free at railway.app — sign in with GitHub)

### Steps:
1. Go to https://railway.app
2. Click "Start a New Project"
3. Click "Deploy from Template"
4. Search for "n8n" → click the n8n template
5. Click "Deploy Now"
6. Wait ~3 minutes for deployment

### After deployment:
1. Go to your project → click the service → go to "Settings"
2. Under "Networking" → click "Generate Domain" → copy your URL (e.g., n8n-production-xxxx.up.railway.app)
3. Go to that URL in your browser
4. Create your admin account (email + password — save these)
5. You now have a live n8n instance

### Set environment variables (important for security):
In Railway → your n8n service → Variables tab, add:
```
N8N_BASIC_AUTH_ACTIVE = true
N8N_BASIC_AUTH_USER = admin
N8N_BASIC_AUTH_PASSWORD = YourStrongPassword123
WEBHOOK_URL = https://your-railway-url.up.railway.app
```

### Free tier limits:
- Railway gives $5 free credit/month
- n8n at low usage costs ~$0.50–$2/month on Railway
- Effectively free for demos and first clients

---

## STEP 2: Deploy Flowise on Render (Free) — 20 minutes

### What you need:
- Render account (free at render.com — sign in with GitHub)

### Steps:
1. Go to https://render.com
2. Click "New" → "Web Service"
3. Connect your GitHub account if not already connected
4. In "Public Git repository" field, paste: `https://github.com/FlowiseAI/Flowise`
5. Configure:
   - **Name:** flowise-yourname
   - **Region:** Oregon (free tier)
   - **Branch:** main
   - **Runtime:** Node
   - **Build command:** `npm install; npm run build`
   - **Start command:** `npx flowise start`
   - **Plan:** Free
6. Add Environment Variables:
   ```
   FLOWISE_USERNAME = admin
   FLOWISE_PASSWORD = YourPassword123
   PORT = 3000
   ```
7. Click "Create Web Service"
8. Wait 5–10 minutes for first deploy

### After deployment:
1. Copy your Render URL (e.g., flowise-yourname.onrender.com)
2. Open it → log in with your username/password
3. You now have Flowise running

### Important free tier note:
Render free tier SLEEPS after 15 minutes of inactivity. First request takes 30–60 seconds to wake up. This is fine for demos. For paid client work, upgrade to Render Starter ($7/month) or use Railway instead.

---

## STEP 3: Set Up OpenAI API Key (Free $5 credit) — 5 minutes

1. Go to https://platform.openai.com
2. Sign up with your email
3. Go to API Keys → Create new secret key → copy it (you only see it once)
4. Save it somewhere safe

### How to add it to n8n:
1. In n8n, go to Settings → Credentials
2. Click "Add Credential" → search "OpenAI"
3. Paste your API key → Save

### How to add it to Flowise:
1. In Flowise, when creating a chatflow, add "ChatOpenAI" node
2. Click the credential field → "Create New"
3. Paste your API key → Save

### Cost management:
- Free credit covers ~50,000 GPT-4o-mini responses or ~5,000 GPT-4o responses
- For client projects, ask the client to use THEIR API key — you build, they pay for usage
- Average small business chatbot cost: $5–$15/month in OpenAI fees

---

## STEP 4: Connect Google Sheets to n8n — 10 minutes

1. In n8n → Settings → Credentials → Add Credential → "Google Sheets OAuth2"
2. You need Google Cloud Console credentials:
   - Go to console.cloud.google.com
   - Create new project → Enable "Google Sheets API" + "Google Drive API"
   - Create OAuth2 credentials → Download JSON
   - Copy Client ID and Client Secret into n8n
3. Click "Connect My Account" → authorize with Google
4. Done — all Google Sheets nodes will work

---

## STEP 5: Import Your First Workflow — 5 minutes

1. In n8n, click "Add Workflow" → "Import from File"
2. Upload `workflows/lead-gen-automation.json` from this project
3. Open the workflow
4. Update the highlighted nodes:
   - Google Sheets: set your sheet ID
   - Gmail: connect your Google account
   - Slack: connect your workspace (or delete this node)
5. Click "Save" → Toggle workflow to "Active"
6. Copy the webhook URL from node 1 — this is what you'll paste into forms

---

## STEP 6: Set Up Payment with Payoneer — 1 week (apply now)

1. Go to https://www.payoneer.com
2. Click "Sign Up" → "Freelancer / Service Provider"
3. Fill in your details (use real name matching your bank)
4. Upload ID (CNIC) when asked
5. Verification takes 3–7 business days
6. Once verified, connect Payoneer to:
   - Upwork: Settings → Get Paid → Add Payment Method → Payoneer
   - Fiverr: Selling → Earnings → Withdraw → Payoneer

---

## STEP 7: Set Up Free Calendly Link — 5 minutes

1. Go to https://calendly.com — sign up free
2. Create a "15-minute meeting" event type
3. Connect your Google Calendar (prevents double bookings)
4. Copy your Calendly link
5. Paste it in:
   - portfolio/index.html → replace "YOUR_CALENDLY_LINK"
   - Your Upwork profile bio
   - Your cold outreach emails
   - Your Fiverr gig descriptions

---

## STEP 8: Host Your Portfolio for Free — 10 minutes

### Option A: GitHub Pages (Free, permanent)
1. Create GitHub account at github.com
2. Create new repository named: `yourusername.github.io`
3. Upload `portfolio/index.html` as `index.html`
4. Go to repository Settings → Pages → Source: main branch
5. Your portfolio is live at: `yourusername.github.io`

### Option B: Netlify (Free, easier)
1. Go to https://netlify.com → sign up
2. Drag and drop your `portfolio` folder onto the dashboard
3. Netlify gives you a free URL instantly (e.g., amazing-name-123.netlify.app)
4. Custom domain optional (not needed to start)

---

## QUICK REFERENCE: Your Tool URLs

After setup, save these:

| Tool | URL | Login |
|---|---|---|
| n8n | https://your-railway-url.up.railway.app | admin / YourPassword |
| Flowise | https://flowise-yourname.onrender.com | admin / YourPassword |
| Payoneer | https://myaccount.payoneer.com | your email |
| Calendly | https://calendly.com/yourname | your email |
| Portfolio | https://yourusername.github.io | GitHub login |

---

## TROUBLESHOOTING

**n8n workflow not triggering:**
- Make sure the workflow is toggled to "Active"
- Check that WEBHOOK_URL environment variable is set correctly in Railway
- Test the webhook URL with a tool like reqbin.com

**Flowise sleeping on Render:**
- First request after inactivity takes 30–60 seconds — normal on free tier
- For demos, open Flowise 2 minutes before showing client

**OpenAI API errors:**
- "Insufficient quota" = add payment method to OpenAI account
- "Rate limit" = you're sending too many requests, add a 1-second delay node in n8n

**Google Sheets not connecting:**
- Make sure you enabled BOTH Google Sheets API AND Google Drive API in Google Cloud Console
- Re-authorize the credential in n8n

**Payoneer not approved:**
- Make sure name matches your bank account exactly
- Use a clear photo of your CNIC
- Contact Payoneer support if stuck after 7 days
