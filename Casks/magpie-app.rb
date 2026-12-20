cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6950"
  sha256 arm:   "c902ad6ddb4c22ac377f6397f3c94e3030f7868e83742ff680c7c8b66798dfa3",
         intel: "9a9ec54b3c4b2b6752307eee23314ed45a870f9809c3e6037dfc6d02cd9876ae"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
