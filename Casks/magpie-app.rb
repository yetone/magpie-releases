cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7978"
  sha256 arm:   "00c4183ff0f0c25dc3f9e02f3b4d8cb639d5798f68bc2103064c5b65124d9f1e",
         intel: "c7877d2c83def8285bcea47abd00d3066a3cc5a10a7de41c9c25495e9373a8b7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
