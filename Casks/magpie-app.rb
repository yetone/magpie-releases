cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7821"
  sha256 arm:   "f8afdd3d91f6d4ed50b594142b2d6bbf7e1b0b71eba622ef139f6640e7fef7d8",
         intel: "40c4e2768f584903e8a289e6e9e4b9448ef2fb69059688f89918da1fbda6cb04"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
