{
  description = "Hyprland configuration framework";

  inputs = {
    empty = {
      url = "file:///dev/null";
      flake = false;
    };
    flake-parts.follows = "empty";
    import-tree.follows = "empty";
    nixpkgs.follows = "empty";
    treefmt-nix.follows = "empty";
  };

  outputs = {self, ...} @ args:
    let
      tackInputs = import ./.tack {
        overrides = args.tackOverrides or {};
        flakeInputs = args;
      };
      resolvedSelf = self // {inherit inputs;};
      inputs = tackInputs // {self = resolvedSelf;};
      inherit (inputs) flake-parts import-tree;
    in
      flake-parts.lib.mkFlake {inherit inputs;} {
        systems = inputs.nixpkgs.lib.systems.flakeExposed;
        imports = [(import-tree ./modules)];
      };
}
