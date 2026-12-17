# Putting the family tree online (free, private)

The page is hosted on **GitHub Pages**. The family data lives in **Firebase** (Google).

**The tree is private.** Anyone who opens the link only sees a "Sign in with Google" screen.
Only Google accounts you add under **Family access** can see the tree, as **Can view** or
**Can edit**. This is enforced by Firebase's security rules, not just by the page.

The GitHub repository holds only the page's code. It has no names in it: the family list
(`people.json`) stays on your computer and goes straight into Firebase.

Everything here is on the free plans. Doing it the first time takes about 15 minutes.

---

## 1. GitHub (hosts the page)

1. Make a free account at https://github.com/signup, unless you already have one.
2. Go to https://github.com/new and fill it in:
   - **Repository name:** `family-tree`
   - Choose **Public**. Free GitHub Pages needs that, and it's fine because the repository
     only holds code.
   - Don't add a README.
   - Click **Create repository**.
3. Copy the address it shows, for example `https://github.com/your-name/family-tree.git`.

## 2. Firebase (stores the tree and handles sign-in)

1. Go to https://console.firebase.google.com and sign in with **your** Google account.
   That account becomes the tree's owner.
2. Click **Create a project** and name it, for example `kattel-family`. You can turn off
   Google Analytics.
3. **Database:** go to **Build → Firestore Database → Create database**, choose a location
   near you, then choose **production mode**.
   - Open the **Rules** tab and replace everything with the contents of `firestore.rules`.
   - Change `OWNER_EMAIL` to your Gmail address, in lower case.
   - Click **Publish**.
4. **Sign-in:** go to **Build → Authentication → Get started → Google**, switch it on and
   click **Save**.
   - Then go to **Authentication → Settings → Authorized domains → Add domain** and add
     `your-name.github.io`, using your GitHub username.
5. **Web app keys:** go to **Project settings** (the gear icon) **→ Your apps**, click the
   `</>` web icon, give it any nickname and click **Register app**.
   - Copy the `firebaseConfig` values it shows into `config.js`.
   - These values aren't secret. The rules from step 3 decide who can see and change what.

## 3. Publish

Run this in PowerShell, in this folder:

```
.\publish.ps1 -Repo https://github.com/your-name/family-tree.git
```

The first time, Git opens a browser window so you can sign in to GitHub.

Then go to the GitHub repository and open **Settings → Pages**:

1. Under **Source**, choose **Deploy from a branch**.
2. Choose **main** and **/ (root)**.
3. Click **Save**.

After a minute or two the site is live at `https://your-name.github.io/family-tree/`.

## 4. First visit

1. Open the site and sign in with your owner Google account.
2. In the yellow bar, tap **Choose file…** and pick `people.json`. It's in the
   `family-tree` folder, next to this `site` folder. This puts the 166 people into the
   database, and you only need to do it once.
3. Tap **Family access** and add each family member's Gmail address, choosing
   **View the tree** or **View and edit**.
4. Send them the link. They sign in with that Google account and see the tree.

## Later: publishing new features

After changing the page, run:

```
.\publish.ps1 -Message "what changed"
```

The site updates in a minute or two. The family data and the access list are kept,
because they live in Firebase, not in these files.
