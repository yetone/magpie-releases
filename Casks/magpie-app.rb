cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7580"
  sha256 arm:   "e02632613c944a28f687843220546a43dd081c848684e21bac1c36fe5be53747",
         intel: "f0b37f5293d423331d40e1a40c4386e906ec19d6e571de7cd847402e72e9dd9f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
