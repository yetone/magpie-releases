cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8040"
  sha256 arm:   "586c39174fbfd3271a9e65005c2e58aece696cc4b0148ead4d15b12b90a50900",
         intel: "2bb5a7fc88be1eb32e1180c805f5602aa38352cfe7fdc94e2a63e97c2dce02d9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
