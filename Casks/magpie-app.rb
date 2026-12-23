cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7163"
  sha256 arm:   "edb1b6be226f0d886aad3c1104c8ba745f6e40cb9d99370b58a991482259eb3a",
         intel: "6056506273d045d07b1ed6ff743bca4d16dee5e299caabdf2195ba8545271577"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
