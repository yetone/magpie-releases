cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5388"
  sha256 arm:   "5b7ff43c5edc9cf6d98ae1ff351f3c35646ce684662b4423657ccc13e33c2f32",
         intel: "dd651fa466a3c2bf3c22405961a0cbb7e6375b23bc19a5cec29ec6342fb2efa1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
