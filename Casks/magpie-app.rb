cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6610"
  sha256 arm:   "9eb232730f55e1fc3a2dc30e26f42f88410be1665f6dc5abb2e183ba5f87c9b9",
         intel: "08ea97a43f0c44a4f8807867518e28a7752cd6842f6f1c6a30936cb950141052"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
