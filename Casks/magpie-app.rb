cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5968"
  sha256 arm:   "b0084b5159c288cccfd8c06408b2f263680528e0f65ba8749e981617adf335c3",
         intel: "af69746c045ee1f9698b1b5a36b917420f6307bf5f461531ffacd56776359234"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
