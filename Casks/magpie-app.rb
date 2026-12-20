cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6986"
  sha256 arm:   "086f9640186a3c487a393cd187dc95b346da39dceef35167a55ee38efbdffca0",
         intel: "09d77548838cc3c80d629683e988ea7facdf66fa876dced6eaafb0e18805a22b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
