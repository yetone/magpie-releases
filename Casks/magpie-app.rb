cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5063"
  sha256 arm:   "3a2d2c3298aef5154434e082a2cf01890761174b8acb04e7eb0e56e1ab4de912",
         intel: "c868535cdf9bafcdaa90db50324d4061890cdd82945a56180c16c5a44f2b0cc9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
