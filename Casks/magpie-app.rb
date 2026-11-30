cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5202"
  sha256 arm:   "2219268d66a3f173d00284a2fc4fab5f450dcb6e07bbb9b37553155070fe29b6",
         intel: "d51f39aaec3bd181c82e4e9bcc80234c7c4c9b1dbdd46e5ab9ac1f631c800a78"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
