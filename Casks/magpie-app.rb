cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7307"
  sha256 arm:   "17be81be0315b67d984b82647e2a28e698c3721e1a03d453b652881a213a90f7",
         intel: "175913cc47b6c0e96ea292880424ae73097ffc2ca96e66af10738900dfb4e5e5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
