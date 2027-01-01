{ lib, ... }:
{
  options.meta.owner.username = lib.mkOption {
    type = lib.types.str;
    description = "Primary user, for features that need to name them (e.g. group membership).";
  };
}
