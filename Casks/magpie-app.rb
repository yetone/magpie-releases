cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5946"
  sha256 arm:   "b66805b5a4bdd9ea169d62e8ed13ec4a7d7d4642c6c9ff53856368fcc67c7991",
         intel: "cbf0a118fcb728685a74ecfea6066adaeac3fb15ff0fd0d95252679e9e20c4ef"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
