cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7827"
  sha256 arm:   "63626d901368e10835729c71c7ec7c28d2cb240e76afafefd7c52585d2adba4a",
         intel: "188970b390cbaa0c9094426774cb6fa7e9431cec4027febacc6708b8286f6d2e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
