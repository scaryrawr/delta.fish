function delta
    set -l theme ""
    
    # Detect OS and use appropriate method
    switch (uname)
        case Darwin
            # macOS: Use defaults command
            set mode (defaults read -g AppleInterfaceStyle 2>/dev/null)
            if test "$mode" = Dark
                set theme dark
            else
                set theme light
            end
            
        case Linux
            # Linux: Try multiple detection methods
            
            # Method 1: Check COLORFGBG environment variable (common in terminals)
            # This is set by many terminal emulators and works in SSH/tmux
            if set -q COLORFGBG
                # COLORFGBG format is "foreground;background"
                # Light backgrounds typically have high values (7, 15, etc.)
                # Dark backgrounds typically have low values (0, 8, etc.)
                set -l bg_color (string split ';' -- $COLORFGBG)[-1]
                if test -n "$bg_color"
                    # Values 0-8 are typically dark backgrounds
                    if test $bg_color -le 8
                        set theme dark
                    else
                        set theme light
                    end
                end
            end
            
            # Method 2: Try gsettings for GNOME/GTK environments
            if test -z "$theme"
                set -l color_scheme (gsettings get org.gnome.desktop.interface color-scheme 2>/dev/null | string trim -c \')
                if test "$color_scheme" = "prefer-dark"
                    set theme dark
                else if test "$color_scheme" = "prefer-light"
                    set theme light
                end
            end
            
            # Method 3: Check for user preference file
            if test -z "$theme" -a -f ~/.config/delta-theme
                set theme (cat ~/.config/delta-theme | string trim)
            end
    end
    
    # Default to light theme if detection failed
    if test -z "$theme"
        set theme light
    end
    
    # Run delta with detected theme
    if test "$theme" = dark
        command delta --dark $argv
    else
        command delta --light $argv
    end
end
