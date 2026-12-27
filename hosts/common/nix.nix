{ ... }:
let
  oneGig = 1073741824;
in
{
  nix = {
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 3d";
      persistent = true;
    };
    settings = {
      min-free = oneGig;
      max-free = oneGig * 4;
      keep-outputs = false;
      keep-derivations = false;
      auto-optimise-store = true;
    };
  };
}
