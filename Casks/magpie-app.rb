cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5135"
  sha256 arm:   "a875b71b8d3c512bec4998c0766537cc0c39527e01737902ade8455b0886178e",
         intel: "70f5e220cc4a2da404d311864c9fd1e596f14b4338dabbe88bfb35e34c467295"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
