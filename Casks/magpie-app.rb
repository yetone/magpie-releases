cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6016"
  sha256 arm:   "62091c1b9c037d362abb63be130e861b0aed91ea9d579e1a8c75def8f7de7008",
         intel: "4697ee0e018b251cc6f9d3569385bf57a9bed8a12bbba4406f07f19c50e203ea"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
