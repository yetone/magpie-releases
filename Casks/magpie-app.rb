cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6440"
  sha256 arm:   "4ff1707650d4b41d91d56b9678a5613adae7b73ac20daa1be064e8978e227e32",
         intel: "92980789c72f1675334d06b7dbcc09a7de570c5f471e94269f387ed5ae13602c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
