cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8193"
  sha256 arm:   "75ad72dc2d1e32efb4bb7c7bfcdbeb328cad9d78cab5132ace2c304be46f0f59",
         intel: "371538ac0de007f7511b5f661527e6d541b3235d957bc6a1fb7310a21b3ac91e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
