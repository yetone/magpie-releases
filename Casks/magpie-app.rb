cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7065"
  sha256 arm:   "c48b55935b85a4bf19c4676a3499d4612ddf2460297a570c411a87a6bff466d4",
         intel: "ff8088ebba825a066387ece4d793e738a6192542ebe09a0d4de4a1ff6b921bc7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
