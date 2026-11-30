cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5181"
  sha256 arm:   "905ab08e93493f2b5075a7016eaf6edc5e7563b91222ed14bb2e7a660405cc5b",
         intel: "87e86a8350fcfb99ee8ec39d8ec3c6b44038e84bad6d299d5bacfa338a9ced9c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
