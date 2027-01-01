cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8192"
  sha256 arm:   "3b26ffa82ae12d06d1ac6fa94e9c1e08ebba7e21b5376ae7e3b530443c196bc2",
         intel: "006d6d29d17920fc150f4a71703208fc7586d0d6fb0505a9b1fd83c45a228125"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
