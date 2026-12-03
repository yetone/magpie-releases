cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5546"
  sha256 arm:   "29361aedadca4bb78b948a4b287bf65b90ffa2722f099d1bc34e03d107dd4d94",
         intel: "ca9847ca532a574e42c141c4a33fe5060310126d68fb6250783148c6abfc2855"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
