cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5572"
  sha256 arm:   "2135b5a2dd77d029e03388ef78a135cd99e635afcda3e4a85e103dfec298a92e",
         intel: "8cc9509c6568498070cda63600aa0df709cf84b6fa7a425ab04c4885f88eb6ab"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
