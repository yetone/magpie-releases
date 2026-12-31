cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8147"
  sha256 arm:   "de717f0105a94019de7033ed0459e92c204cadda09c2a7b049c065a92a9d8635",
         intel: "43e513b92ab8a179cd4ba455fd348b432027ce4b5ec174b5341a723481d4bff0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
