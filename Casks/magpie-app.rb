cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6567"
  sha256 arm:   "92c4d5ef964f291668e43731a520eb53c0d4763bfc382974c3e77b3124412c14",
         intel: "bccd756d85bfc65ba47f7e5f69abcfd0fa94aca9f76067befc75cf62ded01a34"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
