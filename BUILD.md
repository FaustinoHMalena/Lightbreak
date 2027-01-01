# Lightbreak: iPhone build steps
1. Pick an app ID such as com.janedoe.lightbreak. Replace com.yourname.lightbreak in capacitor.config.json and codemagic.yaml. Put your email in privacy.html.
2. GitHub: make a public repository and upload every file in this folder (not the zip).
3. GitHub Settings > Pages > deploy from the main branch. Your privacy and support link is https://USERNAME.github.io/REPO/privacy.html
4. developer.apple.com > Identifiers: register the app ID. App Store Connect > Apps: create the app with that ID.
5. App Store Connect > Users and Access > Integrations: create an API key (App Manager). Download the .p8 file.
6. Codemagic > Team settings > Team integrations > Developer Portal: add the key and name it lightbreak_key.
7. Codemagic > Code signing identities: generate an Apple Distribution certificate. Create an App Store provisioning profile for your app ID at developer.apple.com > Profiles, then fetch it in Codemagic.
8. Codemagic: add your repository and start the "Lightbreak iOS" build.
9. The build appears in App Store Connect > TestFlight. Test it, then add screenshots and submit.


## Ads (Google AdMob)
The project uses Google's TEST ads. Keep them while testing: tapping your own real ads can get the account suspended.
Before release:
1. Create an AdMob account, add the iOS app and create an Interstitial ad unit.
2. In index.html set AD_UNIT to your ad unit ID and AD_TEST to false.
3. In codemagic.yaml replace the GADApplicationIdentifier value with your AdMob app ID.
4. In AdMob > Privacy & messaging, publish a consent message for Europe.
5. Add Google's full SKAdNetwork list to codemagic.yaml, and put app-ads.txt at the root of your developer website.
6. In App Store Connect > App Privacy, declare what the Google Mobile Ads SDK collects (see Google's data disclosure page). "Data not collected" no longer applies.
