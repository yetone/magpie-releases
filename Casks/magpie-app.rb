cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5355"
  sha256 arm:   "aa456a49274c75af889d5c7414e5006f471da781ef61846159297c4a971abf50",
         intel: "f5120e5a7484718b3dd4106921f323d45bf4d91e68fc4cbc814037323c582484"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
