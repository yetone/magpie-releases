cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5174"
  sha256 arm:   "5dbb37369bf71d37b2aa873379b522fd1bb3621074f8d0673b7f07d4640066f8",
         intel: "e4eb886b7e2fce8a21ca2a4dd78c9f76007ecf8368227ed4ef83f92de8c39f67"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
