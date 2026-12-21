cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7036"
  sha256 arm:   "ffed9abaf30c07c5c5cf35bf80f100aaf992ecc1508582710d005b6376737f4c",
         intel: "057145f8d79798157f4fe8fc0ddee7e4fc90d2ec424cc994522f28145cfb43fc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
