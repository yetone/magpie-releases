cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8221"
  sha256 arm:   "10db8ffab55b9e15af5de529199d0181d70a9bc5a1d3944ec48b3c3e39a329f9",
         intel: "9c20a33203251ca798d3115920d4ae43b98a1c9b9b33e6799876717ca5d107f9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
