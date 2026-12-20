cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6936"
  sha256 arm:   "f5b1c74f3893fa66c088f8f46e8a3437371a7b5d2dde35f1d6c77c6056ac6ebb",
         intel: "2942e2a552ff0c284601e7c281587cd61bbfe01d41b392535728d3e93767f729"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
