cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6178"
  sha256 arm:   "aba07efdb2f63763769649d360233dbcdf34cc0d2f93289590c16b210978fe6e",
         intel: "67845e298bdf9411925a61004686e2445755f7e2e91d7973f98e47bcc33b3212"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
