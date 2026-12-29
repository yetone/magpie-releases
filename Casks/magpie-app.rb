cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8021"
  sha256 arm:   "49c09d8e884956ebe1c33cc8144e0001c148dbc3a22da1dceb485d04795082b8",
         intel: "9bc4c4bb2e79762735e1931549a0174c952b4cc9e7f7ced6d2783ed980e8d61d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
