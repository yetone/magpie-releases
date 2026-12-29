cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7983"
  sha256 arm:   "1cc0ae5c1c624c529e062f0193c19e6c0a976b079d83ad8f0387341994f7cd2a",
         intel: "105b8262cdc550816d2e8314a7f7d603e6ca106e3ad1f64fa825250aad3df6e3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
