cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6774"
  sha256 arm:   "44c5bdc34c0a3268b2df88f6aee8fee5b5803225de216bbae349bea7422694d7",
         intel: "c2a2f2d84fc4fd850f9dc7f618e0676ce4e50189c22a0a6adf84a1a360a7aaab"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
