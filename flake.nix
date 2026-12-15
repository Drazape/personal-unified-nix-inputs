{
	description = "flake inputs for my NixOS system";

	inputs = {
		determinate.url = "https://flakehub.com/f/DeterminateSystems/determinate/3";
		nixpkgs.follows = "dryboil/nixpkgs";
		omniflake = {
			type = "github";
			owner = "fzakaria";
			repo = "omniflake";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		dryboil = {
			type = "github";
			owner = "drazape";
			repo = "nix-dryboil";
			ref = "nix-cache"; # latest build from alpha
			inputs.flake-parts.follows = "omniflake/flake-parts";
		};
	};

	outputs = inputs @ {...}: inputs;
}
