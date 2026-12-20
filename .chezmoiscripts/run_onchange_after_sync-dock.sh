#!/bin/bash

if ! command -v dockutil >/dev/null 2>&1; then
  echo "dockutil not installed, skipping Dock sync."
  exit 0
fi

echo "Syncing Dock icons..."
dockutil --remove all --no-restart

dockutil --add "/System/Volumes/Preboot/Cryptexes/App/System/Applications/Safari.app" --no-restart
dockutil --add "/System/Applications/Apps.app" --no-restart
dockutil --add "/System/Applications/Mail.app" --no-restart
dockutil --add "/System/Applications/Messages.app" --no-restart
dockutil --add "/System/Applications/Contacts.app" --no-restart
dockutil --add "/System/Applications/Calendar.app" --no-restart
dockutil --add "/System/Applications/Reminders.app" --no-restart
dockutil --add "/System/Applications/Maps.app" --no-restart
dockutil --add "/System/Applications/Siri AI.app" --no-restart
dockutil --add "/System/Applications/System Settings.app" --no-restart
dockutil --add "/System/Applications/iPhone Mirroring.app" --no-restart
dockutil --add "/System/Applications/Photos.app" --no-restart
dockutil --add "/System/Applications/Notes.app" --no-restart
dockutil --add "/System/Applications/TextEdit.app" --no-restart
dockutil --add "/Applications/Pages Creator Studio.app" --no-restart
dockutil --add "/Applications/Microsoft Word.app" --no-restart
dockutil --add "/Applications/Microsoft PowerPoint.app" --no-restart
dockutil --add "/Applications/Microsoft Excel.app" --no-restart
dockutil --add "/Applications/Copilot.app" --no-restart
dockutil --add "/Applications/DuckDuckGo.app" --no-restart
dockutil --add "/System/Applications/Home.app" --no-restart
dockutil --add "/System/Applications/Utilities/Screen Sharing.app" --no-restart
dockutil --add "/System/Applications/Preview.app" --no-restart
dockutil --add "/Applications/Arc.app" --no-restart
dockutil --add "/Applications/Dia.app" --no-restart
dockutil --add "/Applications/Google Chrome.app" --no-restart
dockutil --add "/Applications/Muse.app" --no-restart
dockutil --add "/Applications/Grok Bot.app" --no-restart
dockutil --add "/Applications/ChatGPT.app" --no-restart
killall Dock
