# Keep Machine Active

## macOS clicker

The macOS version uses [Hammerspoon](https://www.hammerspoon.org/) and adds an on/off control to the menu bar.

1. Install and open Hammerspoon.
2. In Finder, press `Command+Shift+G`, enter `~/.hammerspoon/`, and press Return. If asked, create the folder.
3. Copy `clicker-macos.lua` into that folder.
4. Open `init.lua` in that folder with TextEdit. If it does not exist, create a plain-text file named `init.lua` there.
5. Add this line and save:

	```lua
	dofile(hs.configdir .. "/clicker-macos.lua")
	```

6. Click the Hammerspoon menu-bar icon and choose **Reload Config**. Allow Hammerspoon under **System Settings > Privacy & Security > Accessibility** when macOS asks.

Click **Clicker: OFF** in the menu bar, then choose **Start** to begin or **Stop** to end. The label changes to show whether it is running. Optional keyboard shortcuts are `Ctrl+F3` to start and `Ctrl+Shift+F3` to stop.

While running, it left-clicks and right-clicks at the current pointer position, presses Up, waits 60 seconds, presses Down, and repeats until 5:00 p.m. local time. Keep Hammerspoon open for the controls and actions to work.
