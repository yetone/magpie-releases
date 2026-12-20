cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6973"
  sha256 arm:   "a7895c410924bab61be3ab9dc379ef3e50fd6a4ceb3f6578c99ac231a40dad7f",
         intel: "0c7377a7b01ffcc5a9542419961b184280a111c6d4ae3cbf080170973ae14e38"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
