{
	description = "flake inputs for my NixOS system";

	inputs = {
		determinate = {url = "https://flakehub.com/f/DeterminateSystems/determinate/3";};
		nixpkgs = { type="github"; owner="NixOS"; repo="nixpkgs"; ref="nixos-unstable"; };
		omniflake = {
			type="github"; owner="fzakaria"; repo="omniflake";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		fish-awabbre = {
			type="github"; owner="drazape"; repo="fish-awabbre";
			ref="develop"; # dryBoil, whereas, follows the latest release
			inputs = {
				nixpkgs.follows = "nixpkgs";
				flake-parts.follows = "omniflake/flake-parts";
			};
		};
		dryboil = {
			type="github"; owner="drazape"; repo="nix-dryboil";
			ref="nix-cache"; # latest build from alpha
			inputs = {
				nixpkgs.follows = "nixpkgs";
				flake-parts.follows = "omniflake/flake-parts";
			};
		};
		paperwm = {
			type="github"; owner="paperwm"; repo="PaperWM";
			ref = "develop"; # release is broken
			inputs.flake-utils.follows = "omniflake/flake-utils";
		};
	};

	outputs = inputs@{...}: inputs;
}
