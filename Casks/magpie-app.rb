cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5603"
  sha256 arm:   "e8321ad34c2982d4cc7410e409abbc8e81bff6a7dde2a8ec8217c852ce6855a8",
         intel: "92e0a40b3e35ab254700048d7f45f81163968e37861605b1492dce919e7faf73"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
