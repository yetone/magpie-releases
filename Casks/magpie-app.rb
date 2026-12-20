cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6889"
  sha256 arm:   "bbd277146f4f8ba20b7c53a0145ffcf78ee28f6c57b7b7fe7920558a54adf3ee",
         intel: "3060166df177cfe230be7a2a3419fa1d50373baac5a72473c1ac44bf7856ea62"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
