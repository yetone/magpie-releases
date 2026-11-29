cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5122"
  sha256 arm:   "26cfff00cd6540043d4e1414fd0f5410f6c6036454d33988d40e1f6419c67ac6",
         intel: "9c86f4a7d7dcd14f19d11e2a5336c92678e2a83b694e67b79310b2acc3c39941"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
