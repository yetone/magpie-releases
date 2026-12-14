cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6454"
  sha256 arm:   "c354612976edeb400fdd9030895c5304e424faeeef1b63741d62c44955f7bf14",
         intel: "eff6efae25d97049cb6098ae682fefd8af48bf70f61ae5715e7903f34cf42cb7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
