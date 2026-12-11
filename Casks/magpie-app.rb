cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6209"
  sha256 arm:   "fb9e8669c2de18b01a6efa026912d0de2a024aa5cd53f37f6aba5a85efa5ad18",
         intel: "f118d154407ce52559c9598d9d18abec85f7d0299cfac57115cfffc9b2ec2481"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
