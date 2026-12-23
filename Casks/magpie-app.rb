cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7210"
  sha256 arm:   "d6954f48725ad8df59d14d2adc8bd3378b865753233ace03d8a46fad7310369f",
         intel: "76fe4fd16f24f63bad723471d071a9df233185c3dc68205741c969a29027905b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
