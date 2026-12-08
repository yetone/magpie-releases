cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5960"
  sha256 arm:   "1b49d6b028b9e4694423a0ae2e1af7faea0df4d9ab98facf99e34a2d7e3116e5",
         intel: "4490d9bde03d4b71d87c9bad983f810003da109b7d5ae37053aa15a2297f5483"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
