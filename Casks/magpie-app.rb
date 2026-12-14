cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6430"
  sha256 arm:   "f778ef27691791d4965fe066e73588c4e3209440c5c81ddb7ed211e9d107465c",
         intel: "bb821230115ee2873cb351a2b98cb31dd2804ad20608a9f9e15a588dd80fc8f6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
