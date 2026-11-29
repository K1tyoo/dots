{ pkgs, username, ... }:

{
  system.defaults = {
    dock = {
      autohide = true;
      orientation = "bottom";
      tilesize = 45;
      show-recents = false;
      magnification = false;
      largesize = 16;
      mineffect = "scale";
      minimize-to-application = true;
      showAppExposeGestureEnabled = false;
      mru-spaces = false;
      persistent-others = [
        {
          folder = {
            path = "/Users/${username}/Downloads";
            arrangement = "name";
            displayas = "folder";
            showas = "grid";
          };
        }
      ];
      wvous-tl-corner = 1;
      wvous-tr-corner = 1;
      wvous-bl-corner = 1;
      wvous-br-corner = 1;
    };

    finder = {
      AppleShowAllExtensions = true;
      AppleShowAllFiles = false;
      ShowPathbar = true;
      ShowStatusBar = true;
      FXDefaultSearchScope = "SCcf";
      FXPreferredViewStyle = "Nlsv";
      FXEnableExtensionChangeWarning = false;
      _FXShowPosixPathInTitle = true;
    };

    NSGlobalDomain = {

      "com.apple.mouse.tapBehavior" = 1;
      "com.apple.trackpad.scaling" = 2.5;

      AppleShowScrollBars = "WhenScrolling";

      NSWindowShouldDragOnGesture = true;

      NSAutomaticCapitalizationEnabled = false;
      NSAutomaticDashSubstitutionEnabled = false;
      NSAutomaticPeriodSubstitutionEnabled = false;
      NSAutomaticQuoteSubstitutionEnabled = false;
      NSAutomaticSpellingCorrectionEnabled = false;
      NSNavPanelExpandedStateForSaveMode = true;
      NSNavPanelExpandedStateForSaveMode2 = true;
      PMPrintingExpandedStateForPrint = true;
      PMPrintingExpandedStateForPrint2 = true;
    };

    loginwindow = {
      GuestEnabled = false;
      DisableConsoleAccess = true;
    };

    WindowManager.GloballyEnabled = true;

    spaces.spans-displays = false;

    trackpad = {
      Clicking = true;
      TrackpadRightClick = true;
      TrackpadThreeFingerDrag = true;
    };

    screencapture = {
      location = "~/Pictures/Screenshots";
      type = "png";
      disable-shadow = true;
    };

    menuExtraClock = {
      Show24Hour = false;
      ShowAMPM = true;
      ShowDate = 1;
      ShowDayOfWeek = true;
    };

    CustomUserPreferences = {
      NSGlobalDomain = {
        ApplePressAndHoldEnabled = false;
      };
    };
  };

  security.pam.services.sudo_local.touchIdAuth = true;
}
