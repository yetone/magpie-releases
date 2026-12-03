cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5453"
  sha256 arm:   "89453c5df0c3186f4fbf3a1881eed638c50caa4010afac3826c60a17f8bfdda9",
         intel: "bc99fbf4e0b9d5b504a93519f2c6403639ad8d1f7ef1fb229e204d38d4b24849"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
