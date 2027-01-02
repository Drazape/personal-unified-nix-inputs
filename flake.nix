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
			ref = "cache"; # latest build from alpha
			inputs.flake-parts.follows = "omniflake/flake-parts";
		};
		# until catched by omniflake
		alt-for-ansi = {
			type = "github";
			owner = "Drazape";
			repo = "Alt-for-ANSI";
		};
	};

	outputs = inputs @ {...}: inputs;
}
