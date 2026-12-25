cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7584"
  sha256 arm:   "ac098419a4c60b4b4ebdc9c620764dbc85d86b5c3fc0b63467d037d9b3fa3b0f",
         intel: "c42da37e6dbffd956b381707d354e1e03f3f705a9e1d3a36091c67a90ec8abd4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
