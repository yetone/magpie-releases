cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7579"
  sha256 arm:   "401e7d6bb30f6c1110d687df16af0eb6cf12e7b17ef090365473abf28d2ebd48",
         intel: "da670b1636c74b32bf2a5ab2f11be6b7e1ee49e5dbbe4195d07c7c9ec504d9b7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
