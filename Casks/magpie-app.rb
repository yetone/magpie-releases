cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6991"
  sha256 arm:   "9f7308c602a31ad77878419c56044b4604afafdd8d40af7b141924e6d0f1ba57",
         intel: "9d5ba11c3a96e5f65c2133c73ec3d77ec136115ae66282d942da4aa5e5428eba"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
