cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7265"
  sha256 arm:   "3af9cf81646927fe0c067a5ae0429bb08a0861a25809608f7a314b15ab1bc7be",
         intel: "8e025287d6edef86c215d694aa2c1a329f36f6ab74eced6c521d835c0419a9de"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
