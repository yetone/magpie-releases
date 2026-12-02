cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5335"
  sha256 arm:   "df8a7d9510bf64344b6f4d8c8dc0d29dbe597a80b98229986de2b11e33d71dc1",
         intel: "80437ae039703b00b71250ab0de8f24deefe0e744e307deb2945ba65b9a068aa"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
