cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5126"
  sha256 arm:   "63daba4cf5bc5f4ddb2f552b1c2b7ca07c468390624407cdbb3f42e1bd512b85",
         intel: "14e56b6b08c5a6e999645c3ad0d110befa77e47b963fb166335e623bf1be84bb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
