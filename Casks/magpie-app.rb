cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6559"
  sha256 arm:   "8453ccb78ec5bbe9f8996712a9271082a3442a87e7131a781512abc95cbcd695",
         intel: "4a353a99bb5e96d9b108ab7d89d6c8b5141d9d7d1a142f32c70f062c527949fe"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
