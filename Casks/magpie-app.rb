cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8074"
  sha256 arm:   "5fd2373f2aa65258838dd3ab0943eb6e0193e49adec3a7bbcd47b61922349865",
         intel: "6f6964e24c574754072e38400d3aa3394843affcee02d5d15fe4fa5537229830"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
