cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6501"
  sha256 arm:   "7c4b55be71c179472a9610516f0c4f7fcd2596342572fba27b2ffd1f15729448",
         intel: "6ef7c26e88613581e7e4191a6636914296c81440910829f492bd0e84cf169c88"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
