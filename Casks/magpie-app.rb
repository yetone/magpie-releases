cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7931"
  sha256 arm:   "020a652f88ba1d56c35b8fc1eca59e028d9414be9b7a6cc1af3cfc1f36d50a3c",
         intel: "bf5df4604bfa67ee350f2085a664be4bb7ba3542d88dcf376afa95e7a60039e0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
