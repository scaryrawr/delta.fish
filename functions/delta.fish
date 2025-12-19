function delta
    # Detect macOS light/dark mode
    set mode (defaults read -g AppleInterfaceStyle 2>/dev/null)
    if test "$mode" = Dark
        command delta --dark $argv
    else
        command delta --light $argv
    end
end
