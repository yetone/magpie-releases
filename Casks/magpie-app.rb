cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7287"
  sha256 arm:   "a94e54ee9654d979db3fb6cf863b952d30dfe0d8bcf9de112ce2fadd3e3cb802",
         intel: "d850a4869334f3a4098951b5ec73216ebb996c53247af2a3e0b09ed53bffe3ce"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
