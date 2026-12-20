cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6853"
  sha256 arm:   "b2e9b4b18d4b23f875637550b4e9a529c89e3f3d8d8dc9aea2beab578ff7eb16",
         intel: "31816b16577c32421a988318726bd350e08f7debf829f5e6b5d21d1db4f3a241"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
