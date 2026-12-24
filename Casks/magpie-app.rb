cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7514"
  sha256 arm:   "519758bd074fff9d03bde277a85dffb944a4661dbccfd1a3e261f181776db11b",
         intel: "8dfeab3736cf609ad203cf7dfbd21ad6a4d993b00a47ca9bc3d5184e0e90696c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
