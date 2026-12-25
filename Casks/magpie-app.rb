cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7640"
  sha256 arm:   "2c69b4caaf46d4de7ba71bdca23436047e61a9a5b705e20169866a01b0bda9bb",
         intel: "017b37cdb45fd0fc1a4a635d339b5db9db17f0e365627a75152f616cbc7d276a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
