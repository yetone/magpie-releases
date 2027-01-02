cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8240"
  sha256 arm:   "a6f5641769d9c1b4825e1a09a32b159173720386b8de2b24d483f127436d8f62",
         intel: "252aee603d4f0a611f6615742c2f5bac0f0ebeca7405d0908a9b57bc9b48efbe"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
