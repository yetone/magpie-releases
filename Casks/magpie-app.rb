cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6105"
  sha256 arm:   "e61cfece01da1a2172952da7e78fc6d9e7fb2ab1532482df94782de86ed41dc3",
         intel: "b64742cb2a3c009b96c77d9915fab77c39813b9becb68c907b7375a8267a4858"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
