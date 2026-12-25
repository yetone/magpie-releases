cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7706"
  sha256 arm:   "9e36d3b038fc627bda33b5e3c4c667933fdedad42c04f93d72d732ba82ff7065",
         intel: "6a7bc6842cf1e372ee52e9dbd977da3488547501bd6ed046478288631fe80098"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
