cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7366"
  sha256 arm:   "938f1f92316466f7cc6ab61aa7acf4523ff2392c1c46049484b01938357ba7c2",
         intel: "526becf5853d884e7eed121d75739df51f279726e4e4941d29c642bd4738d0e6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
