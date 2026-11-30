cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5220"
  sha256 arm:   "31e27d39d626c5ca2499c4dd29692323d713bc5c6ac640d5a039965898e6a5e3",
         intel: "f347a6b37a373740d19a6c34eb02b163b608d63e052b58e8642cbc9aa5e53dce"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
