cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6320"
  sha256 arm:   "195458984b2285bcb3233a9ad4137268b5886727ecffbd81f325f6afe8352bd3",
         intel: "d5140636f55fdd7d2a927ebeecd8399dea10c7eee8ce1379639c916fefa7988b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
