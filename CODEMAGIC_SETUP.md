# Codemagic Setup Guide

Follow these steps to deploy your calculator app using Codemagic:

## Step 1: Push to Git Repository

1. Initialize git (if not already done):
   ```bash
   git init
   git add .
   git commit -m "Initial commit: Calculator app"
   ```

2. Create a repository on GitHub, GitLab, or Bitbucket

3. Push your code:
   ```bash
   git remote add origin <your-repository-url>
   git push -u origin main
   ```

## Step 2: Set Up Codemagic

1. **Sign up/Login**
   - Go to [codemagic.io](https://codemagic.io)
   - Sign up with your GitHub/GitLab/Bitbucket account

2. **Add Application**
   - Click "Add application"
   - Select your repository
   - Choose "Flutter" as the project type
   - Codemagic will automatically detect the `codemagic.yaml` file

3. **Start Build**
   - Click "Start new build"
   - Select the workflow: "Android Calculator App"
   - Click "Start new build"

## Step 3: Download and Install APK

1. **Wait for Build to Complete**
   - The build typically takes 5-10 minutes
   - You'll receive an email notification when it's done

2. **Download APK**
   - Go to the build page in Codemagic
   - Scroll to "Artifacts" section
   - Download the `.apk` file (usually named `app-release.apk`)

3. **Install on Your Phone**
   - Transfer the APK file to your Android phone (via USB, email, or cloud storage)
   - On your phone, go to Settings > Security
   - Enable "Install from Unknown Sources" or "Install unknown apps" (varies by Android version)
   - Open the APK file using a file manager
   - Tap "Install"
   - Once installed, you can find the Calculator app in your app drawer

## Troubleshooting

- **Build fails?** Check the build logs in Codemagic for error messages
- **Can't install APK?** Make sure "Install from Unknown Sources" is enabled
- **App crashes?** Check that your phone meets the minimum Android version (API 21+)

## Next Steps

- For production releases, consider setting up code signing in Codemagic
- You can configure automatic builds on every commit
- Set up distribution to Google Play Store if needed

