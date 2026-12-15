cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6542"
  sha256 arm:   "94e78c00bb37206c8d36fcd30a74743d5f0741945ac409f34e0a229533e041a3",
         intel: "b3aed8d5986f2ebbf37e09d75eefe339e44070e9aeb436ac723c9f0b22c74d98"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
