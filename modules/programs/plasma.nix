{inputs, ...}: let
  titleBarRule = "336dfa3c-924f-4b2a-8c71-8e8c5da2c85b";
in {
  imports = [inputs.plasma-manager.homeModules.plasma-manager];

  programs.plasma = {
    enable = true;
    workspace.colorScheme = "BreezeDark";

    configFile = {
      "kxkbrc".Layout = {
        Options = "caps:escape_shifted_capslock";
        ResetOldOptions = true;
      };
      # Set the count without replacing KWin's existing desktop IDs.
      "kwinrc".Desktops = {
        Number = 2;
        Rows = 1;
      };
      "kwinrulesrc" = {
        General.Order = titleBarRule;
        ${titleBarRule} = {
          Description = "Hide title bars on normal windows";
          decorationpolicy = "none";
          decorationpolicyrule = 2;
          types = 1;
        };
      };
    };

    startup.desktopScript.remove-pager = {
      runAlways = true;
      text = ''
        for (const panel of panels()) {
          for (const widget of panel.widgets()) {
            if (widget.type === "org.kde.plasma.pager") {
              widget.remove();
            }
          }
        }
      '';
    };
  };
}
