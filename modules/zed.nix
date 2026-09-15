{
  programs.zed-editor = {
    enable = true;

    # Installed by Homebrew in hosts/macos.nix and by Nix package in modules/linux-desktop.nix.
    package = null;

    mutableUserSettings = false;

    userSettings = {
      vim_mode = true;

      search = {
        regex = true;
      };
      use_smartcase_search = true;

      theme = {
        mode = "dark";
        light = "Gruvbox Light Hard";
        dark = "Gruvbox Dark";
      };

      title_bar = {
        show_sign_in = false;
      };

      telemetry = {
        "diagnostics" = false;
        "metrics" = false;
      };
    };
  };
}
