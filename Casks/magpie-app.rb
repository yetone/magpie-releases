cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7457"
  sha256 arm:   "d4908841e566883f77b39ed45434793918ebc7d68e9b4b47accbb766505323e9",
         intel: "d86b45c6791ac97b498a7634cb046d6ca66b432e7ac356b6e5097b406ee8eca2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
