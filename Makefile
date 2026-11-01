.PHONY: stow install setup

default: install stow

PACKAGES = $(patsubst %/, %, $(wildcard */))

stow:
	@stow $(PACKAGES) --target $(HOME)

install:
	@brew bundle --verbose

setup:
	# Finder
	@defaults -currentHost write com.apple.screensaver "idleTime" -int 0 # Disable the screensaver
	@defaults write com.apple.finder "AppleShowAllFiles" -bool true # Show hidden files in the Finder
	@defaults write -globalDomain "AppleShowAllExtensions" -bool true # Show file extensions in Finder
	@defaults write com.apple.finder "ShowPathbar" -bool true # Show path bar in Finder
	@defaults write com.apple.finder "ShowHardDrivesOnDesktop" -bool false # Hide Macintosh HD on Desktop
	@defaults write com.apple.finder "ShowExternalHardDrivesOnDesktop" -bool true # Show external harddrives on Desktop
	@defaults write com.apple.finder "ShowRemovableMediaOnDesktop" -bool true # Show removable harddrives on Desktop
	@defaults write com.apple.finder "ShowMountedServersOnDesktop" -bool true
	@defaults write com.apple.finder "ShowRemovableMediaOnDesktop" -bool true
	@defaults write com.apple.Finder "FXPreferredViewStyle" "clmv" # Use column view by default in Finder
	@defaults write -g "NSTableViewDefaultSizeMode" -int 1 # Set Finder sidebar icon size to small
	@defaults write com.apple.desktopservices "DSDontWriteNetworkStores" -bool true # Avoid creating .DS_Store files on network
	@defaults write com.apple.desktopservices "DSDontWriteUSBStores" -bool true # Avoid creating .DS_Store files on USB volumes
	@defaults write -g "NSNavPanelExpandedStateForSaveMode" -bool true # Expand save panel by default
	@defaults write com.apple.WindowManager "EnableStandardClickToShowDesktop" -bool false # Disable click-to-show Desktop
	@defaults write com.apple.finder "AppleShowAllFiles" -bool false # Hide hidden files by default
	@defaults write com.apple.finder "ShowStatusBar" -bool true # Show status bar
	@defaults write com.apple.finder "QLEnableTextSelection" -bool true # Allow text selection in Quick Look
	@defaults write com.apple.finder "_FXShowPosixPathInTitle" -bool false # Don't display full POSIX path as Finder window title
	@defaults write NSGlobalDomain "com.apple.springing.enabled" -bool true # Enable spring loading for directories
	@defaults write NSGlobalDomain "com.apple.springing.delay" -float 0.1 # Remove the spring loading delay for directories
	@defaults write com.apple.finder "FXDefaultSearchScope" -string "SCcf" # When performing a search, search the current folder by default
	@defaults write com.apple.finder "FXEnableExtensionChangeWarning" -bool false # Disable the warning when changing a file extension
	@defaults write -g "NSConvolutionOverride1" -float 4 # Set corner radius for all windows to make them looks like rectangles

	# Enable snap-to-grid for icons on the desktop and in other icon views
	@/usr/libexec/PlistBuddy -c "Set :DesktopViewSettings:IconViewSettings:arrangeBy grid" ~/Library/Preferences/com.apple.finder.plist
	@/usr/libexec/PlistBuddy -c "Set :FK_StandardViewSettings:IconViewSettings:arrangeBy grid" ~/Library/Preferences/com.apple.finder.plist
	@/usr/libexec/PlistBuddy -c "Set :StandardViewSettings:IconViewSettings:arrangeBy grid" ~/Library/Preferences/com.apple.finder.plist

	# Set the size of icons on the desktop and in other icon views
	@/usr/libexec/PlistBuddy -c "Set :DesktopViewSettings:IconViewSettings:iconSize 64" ~/Library/Preferences/com.apple.finder.plist
	@/usr/libexec/PlistBuddy -c "Set :FK_StandardViewSettings:IconViewSettings:iconSize 64" ~/Library/Preferences/com.apple.finder.plist
	@/usr/libexec/PlistBuddy -c "Set :StandardViewSettings:IconViewSettings:iconSize 64" ~/Library/Preferences/com.apple.finder.plist

	@chflags nohidden ~/Library # Show the ~/Library folder

	# Set Desktop as the default location for new Finder windows
	# For other paths, use `PfLo` and `file:///full/path/here/`
	@defaults write com.apple.finder "NewWindowTarget" -string "PfDe"
	@defaults write com.apple.finder "NewWindowTargetPath" -string "file://${HOME}/Desktop/"

	# Dock
	@defaults write com.apple.dock "autohide" -bool true # Auto-hide dock
	@defaults write com.apple.dock "show-recents" -bool false # Don't show recent apps in dock
	@defaults write com.apple.dock "tilesize" -int 36 # Set the icon size of Dock items to 36 pixels
	@defaults write com.apple.dock "expose-animation-duration" -float 0.15 # Speed up Mission Control animations

	# Disable the 'reduce transparency' option. Save GPU cycles.
	@defaults write com.apple.universalaccess "reduceTransparency" -bool false

	# Hot corners
	# Possible values:
	#  0: no-op
	#  2: Mission Control
	#  3: Show application windows
	#  4: Desktop
	#  5: Start screen saver
	#  6: Disable screen saver
	#  7: Dashboard
	# 10: Put display to sleep
	# 11: Launchpad
	# 12: Notification Center
	# Bottom right screen corner → Mission Control
	@defaults write com.apple.dock "wvous-br-corner" -int 2
	@defaults write com.apple.dock "wvous-br-modifier" -int 0
	# Top right screen corner → Put display to sleep
	@defaults write com.apple.dock "wvous-tr-corner" -int 10
	@defaults write com.apple.dock "wvous-tr-modifier" -int 0
	# Bottom left screen corner → Desktop
	@defaults write com.apple.dock "wvous-bl-corner" -int 4
	@defaults write com.apple.dock "wvous-bl-modifier" -int 0

	# Input
	# Set fast key-repeat-rate
	@defaults write -globalDomain "InitialKeyRepeat" -int 20
	@defaults write -globalDomain "KeyRepeat" -int 1

	# Set fast scroll speed
	@defaults write -globalDomain "com.apple.mouse.scaling" -int 2
	@defaults write -globalDomain "com.apple.trackpad.scaling" -int 2

	@defaults write -g AppleShowScrollBars -string "WhenScrolling" # Show scrollbars when scrolling
	@defaults write NSGlobalDomain "ApplePressAndHoldEnabled" -bool false # Disable press-and-hold for keys in favor of key repeat

	# Safari
	# Enable the Develop menu and the Web Inspector in Safari
	@defaults write com.apple.Safari "IncludeDevelopMenu" -bool true
	@defaults write com.apple.Safari "WebKitDeveloperExtrasEnabledPreferenceKey" -bool true
	@defaults write com.apple.Safari "com.apple.Safari.ContentPageGroupIdentifier.WebKit2DeveloperExtrasEnabled" -bool true
	@defaults write NSGlobalDomain "WebKitDeveloperExtras" -bool true # Add a context menu item for showing the Web Inspector in web views

	# Mail
	@defaults write com.apple.mail "AddressesIncludeNameOnPasteboard" -bool false # Copy email addresses as `foo@example.com` instead of `Foo Bar <foo@example.com>` in Mail.app

	# Activity Monitor 
	@defaults write com.apple.ActivityMonitor "OpenMainWindow" -bool true # Show the main window when launching Activity Monitor
	@defaults write com.apple.ActivityMonitor "ShowCategory" -int 0 # Show all processes in Activity Monitor

	# App Store.
	@defaults write com.apple.appstore "InAppReviewEnabled" -int 0 # Disable in-app rating requests from apps downloaded from the App Store.

	# Screen
	@defaults write com.apple.screencapture "location" -string "${HOME}/Downloads" # Save screenshots to Downloads folder.
	@defaults write com.apple.screencapture "type" -string "png" # Save screenshots in PNG format (other options: BMP, GIF, JPG, PDF, TIFF)
	@defaults write com.apple.screencapture "disable-shadow" -bool true # Disable shadow in screenshots
