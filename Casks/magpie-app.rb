cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8119"
  sha256 arm:   "ecd487ce2c85ba4096885b3826d1cdc9d670b5efe6689f7e74b8c4c49810f016",
         intel: "daa2fd6e7735c9de39bdad82e9af6b5b5b549d33a843e973fa0fb9e5922db453"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
