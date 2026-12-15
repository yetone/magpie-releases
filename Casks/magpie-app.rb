cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6536"
  sha256 arm:   "6d2a8b500c6dca1d7f4c35f858fa435e3cfec7552bace6e98780323ff6690db0",
         intel: "8341ec0f18ac0b141429bdf50bf723e10c3aa4979bef88c5028081a8a104d283"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
