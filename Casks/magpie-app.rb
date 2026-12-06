cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5848"
  sha256 arm:   "7be216a309412611db8f2236fd14e5c56479590af77308e109b6e5e66e5305b1",
         intel: "7b01bdb22094f024bfa5b3970506d960f6beabffcd6ef638934aba0740d8f7d2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
