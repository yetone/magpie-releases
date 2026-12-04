cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5669"
  sha256 arm:   "1b9878c33c2a66ec2eaf594eda1b9062681aa828e4d1994a2d2b339a08b2136c",
         intel: "24ae66e11d1981febf779fb08c51e8fd9e1e12e090b11dafe3248173f71a6a50"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
