cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7865"
  sha256 arm:   "b0d0be6dceb720c57ae1bbce2cc4d42604dcc47de1569ed181ed4a4ce986cc2b",
         intel: "59309af3341160d7ebf1c080502451d39643e72a545bbdcd18c9af3ca5e3cba0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
