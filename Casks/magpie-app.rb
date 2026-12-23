cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7176"
  sha256 arm:   "69844f8d83649edfc2a8652e1aedffa33b268fa5d995daf8fb97ef23da8014ed",
         intel: "e75b4a05175822c6a625ee3dbd002b9f146ab376b01a0a03c095506a4afd091e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
