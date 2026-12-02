cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5412"
  sha256 arm:   "5e453bc81111d6e8f0a5186070cc9dfe5811113ebacf0955921181a1ffe059c2",
         intel: "24500cf910a9949fb5332a199e9300f85059772cf432c5408dd485e0099776f7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
