# https://ryantm.github.io/nixpkgs/languages-frameworks/rust/
# https://github.com/oxalica/rust-overlay
{
  lib,
  fetchFromGitHub,
  rustPlatform,
}:
rustPlatform.buildRustPackage rec {
  pname = "logss";
  version = "0.0.4";

  src = fetchFromGitHub {
    owner = "todoesverso";
    repo = "logss";
    rev = "9005905752ce6ac37b8d97a261446afe4c44a683";
    hash = "sha256-b4yxePBe2SmMHXeI7PaipaixNlEPdZT480eSR+7RO04=";
  };

  cargoHash = "sha256-+5taM8QQaeTwYGWW9CYNonDL824J+r1+mphEulVZriM=";

  doCheck = false;

  meta = with lib; {
    description = "A TUI for logs";
    homepage = "https://github.com/todoesverso/logss";
    license = licenses.mit;
    mainProgram = "logss";
  };
}
