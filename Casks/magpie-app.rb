cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7638"
  sha256 arm:   "391a62d93a59381f8abf4363c5bdedb328c36e3982810099391d8ce6fa876404",
         intel: "942efd3350c113f06eacbf485e9ec825cd06a6ed3387d8da9a416963f765fc33"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
