cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5523"
  sha256 arm:   "54c7462741a705c8e3057d489bd73fe2a3d72795bc40f7b4697f9ae97eafd8ae",
         intel: "cb85e4141062b87f55767f93edcd4684438302f630e20e6fd9f8b7c956815af4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
