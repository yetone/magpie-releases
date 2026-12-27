cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7858"
  sha256 arm:   "0f23f122a6ca13d29d56d147616e45b801918b089b6806a3c11e7f4dfa9df6c4",
         intel: "9957055ae8be367fb6c1674e3a3cce1ca5f35cb3d2f59ce37bb86599f9e15ac6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
