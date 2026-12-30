cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8089"
  sha256 arm:   "da594420214244593a0d6497be3d94d201eed44ec0dd432878284074b0e7a97c",
         intel: "6f2eb525c81067437f7709ddd574cf3f1022dbc57530ad04bc51fb2c653e9a58"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
