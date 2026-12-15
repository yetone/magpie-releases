cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6534"
  sha256 arm:   "7ff9fce43b1c65a98d0b393855cadf2a084bb4fdea82d39d2f8e01b524b0f213",
         intel: "895c7fe80cb17a40e591d17e0241816439f613a7b7086208df25b631fa4db260"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
