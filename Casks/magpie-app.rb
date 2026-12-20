cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6942"
  sha256 arm:   "0ca47740300463c351ae4f1a1d76b3adebed4524aadf308d13f03375dc543881",
         intel: "18c8705b39275f7fafb86fc4f6bf93132b9be4241959a904f2c1d19ffc7c6d23"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
