# finix-plymouth

Minimal finix boot splash: centered logo on black with a thin progress bar.
Bar fills over `T` seconds (top of `finix-theme.script`) then holds until boot
ends. Password prompts show a row of squares. Theme name is `finix-theme`, the
default of `programs.plymouth.settings.Daemon.Theme`, so nothing else to set.

```nix
inputs.finix-plymouth.url = "github:aniruddhgutta/finix-plymouth";

nixpkgs.overlays = [ inputs.finix-plymouth.overlays.default ];
programs.plymouth = {
  enable = true;
  theme = pkgs.finix-plymouth;
};
```
