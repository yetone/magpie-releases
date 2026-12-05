cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5695"
  sha256 arm:   "797f51c05ae6ad8c1e34c0eb51dfc2c75335a96a33d1d1331130c06ea22e1a05",
         intel: "01aaadd8ee1c02ec5bc4dadf20a5a13a687ffa6e73d38ecae446a8574e97a08d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
