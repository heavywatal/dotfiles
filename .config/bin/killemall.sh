#!/bin/sh
set -x

uid=$(id -u)
launchctl disable gui/"$uid"/com.apple.mediaanalysisd
for pid in $(pgrep mediaanalysisd); do
  kill -STOP "$pid"
done

ls -l ~/Library/Launch* /Library/Launch*

rm -f ~/Library/LaunchAgents/com.google.*
rm -f ~/Library/LaunchAgents/mega.mac.megaupdater.plist
rm -f /Library/Launch*/com.google.*
rm -f /Library/Launch*/com.microsoft.*
rm -f /Library/Launch*/us.zoom*
rm -rf "/Applications/Microsoft Teams.app/Contents/Library/"Launch*
rm -rf "/Applications/Google Docs.app"
rm -rf "/Applications/Google Sheets.app"
rm -rf "/Applications/Google Slides.app"
rm -rf "/Applications/Google Chrome.app/Contents/Frameworks/Google Chrome Framework.framework"/Versions/*/Helpers/GoogleUpdater.app
rm -rf "/Applications/Google Chrome.app/Contents/Library/"Launch*
rm -rf "${HOME}/Library/Application Support/Google/GoogleUpdater/"
rm -rf "/Library/Application Support/Google/GoogleUpdater/"
rm -rf "/Library/Google/GoogleSoftwareUpdate/"

if [ -e "/Applications/Amazon Music.app" ]; then
  rm -f ~/Library/LaunchAgents/com.amazon.music.*
  rm -f "/Applications/Amazon Music.app/Contents/MacOS/Amazon Music Helper"
  killall "Amazon Music Helper"
  launchctl kill SIGKILL gui/"$uid"/com.amazon.music
  launchctl bootout gui/"$uid"/com.amazon.music
fi

chmod 0000 /Applications/Dropbox.app/Contents/Resources/DropboxHelperInstaller.tgz
