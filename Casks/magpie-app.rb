cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7289"
  sha256 arm:   "b3aee8fbdc7a5dfbbcaac359f86fafb92e619fe257027dd8be26e0f7420e113d",
         intel: "b3452930f4647b62cee2ec1c9b37bc3f7cc0f3e7776bed7f0795d1165b227973"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
