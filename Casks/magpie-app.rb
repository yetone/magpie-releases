cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5787"
  sha256 arm:   "adefbac77a2a894ca80e92fd0d374476b5b0ef2f67cc27dc03894e4604369c93",
         intel: "e3577b732d7f0a2d1760235abec2f3e0e1c878d205be361d2634db2ef7ad29ca"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
