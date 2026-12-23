cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7234"
  sha256 arm:   "da29ca871d427d31305586990c6d761f297f82549142b33f5764ee3fb540d441",
         intel: "6e9ef6fea9919858b51bffae84310d432dc09fe6f38a87c728e5d14c09fe31ff"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
