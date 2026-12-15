cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6518"
  sha256 arm:   "448cc655dfc3ddee2ae09e91665996602ab057cd1551d811746aab32d2998a6a",
         intel: "74f882d645a5a1e5e282e65c39830643bce2676d836cffbbcf636725fb613df1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
