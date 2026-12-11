cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6208"
  sha256 arm:   "2abe9d6e0a3ecb6ddcf857ba9512b5da7886cb7d75322c686c48ee5c50600ce1",
         intel: "9c57eb1e015d089c50947371e88cb785bdb699b9f017bc26e3cb1354d0a642d0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
