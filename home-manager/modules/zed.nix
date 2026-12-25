{ pkgs, ... }: {
  programs.zed-editor = {
    enable = true;
    package = pkgs.zed-editor;

    extensions = [
      "nix"
      "gruvbox"
      "material-icon-theme"
      "toml"
    ];

    extraPackages = with pkgs; [
      nixd
      nixfmt
      rust-analyzer
    ];

    userSettings = {

      auto_update = false;
      autosave = "off";
      ensure_final_newline_on_save = true;
      format_on_save = "on";
      soft_wrap = "editor_width";
      mouse_wheel_zoom = true;
      telemetry = {
        diagnostics = false;
        metrics = false;
      };

      theme = "Gruvbox Dark";
      icon_theme = "Material Icon Theme";
      buffer_font_family = "Roboto Mono";
      minimap.show = "never";
      sticky_scroll.enabled = false;
      scroll_beyond_last_line = "off";

      git.inline_blame.enabled = true;

      load_direnv = "shell_hook";
      base_keymap = "VSCode";

      features.edit_prediction_provider = "none";

      # Nix
      languages.Nix = {
        language_servers = [
          "nixd"
          "!nil"
        ];
        formatter = "language_server";
      };

      lsp = {
        nixd = {
          binary = {
            ignore_system_version = false;
          };
          settings = {
            formatting = {
              command = [
                "nixfmt"
              ];
            };
            diagnostic = {
              suppress = [
                "sema-extra-with"
                "sema-extra-rec"
              ];
            };
          };
        };

        rust-analyzer.binary = {
          path_lookup = true;
        };
      };
    };
  };
}
