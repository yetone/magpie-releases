cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6033"
  sha256 arm:   "0a7febe70c5bb65c96ae6b9cf507010dba301b5b026350e3ee22a454dc2170db",
         intel: "99abdcd070b181dcf1d2c5e10344e4294972a0fd3899500c936cf3fd3bf25288"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
