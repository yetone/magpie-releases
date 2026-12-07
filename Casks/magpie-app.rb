cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5867"
  sha256 arm:   "bb0d0b54adde01d30fde17bc5464c562a04606018808dd292cab113c3ba24e43",
         intel: "3a9318c215dc8634240ca3ba7df82d7ba4d4a73b60a969577d8c65886057c467"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
