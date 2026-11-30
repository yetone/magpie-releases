cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5210"
  sha256 arm:   "937cae801e37c365bd3121a4ba96fbc858ac209d5143379882b2cd867193e9a9",
         intel: "1e43c9a22303caff81d2950283ab9f8620d1b0e8048b7cd1feff65486584eeea"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
