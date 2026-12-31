{inputs, ...}: {
  imports = [inputs.treefmt-nix.flakeModule];

  perSystem = _: {
    treefmt = {
      programs = {
        # keep-sorted start
        alejandra.enable = true;
        deadnix.enable = true;
        keep-sorted.enable = true;
        nixf-diagnose.enable = true;
        rumdl-format.enable = true;
        statix.enable = true;
        yamllint.enable = true;
        # keep-sorted end

        yamlfmt = {
          enable = true;
          settings.formatter.include_document_start = true;
        };
      };

      projectRootFile = "flake.nix";

      settings.global.excludes = [
        # keep-sorted start
        ".direnv/*"
        ".tack/*"
        "assets/hylix-infra-sample.lua"
        # keep-sorted end
      ];
    };
  };
}
