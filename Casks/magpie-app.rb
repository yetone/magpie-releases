cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6390"
  sha256 arm:   "f7efd8cf4d121b1d3734466f028ae3a5674edb78798ab6d1067e17328d948f40",
         intel: "ad93e8847f8b23187ebed3fea15545a13a7ceec0dccf60177a264da2a607f446"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
