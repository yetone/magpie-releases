cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5888"
  sha256 arm:   "9cf839361713899004cba7871b8dcdc468843b568bdab684da2caad1c327600a",
         intel: "6e10c4be7cfbf3ae0543e6e7ac030c0002893447852de8e6cf15770fecccda5f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
