cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5185"
  sha256 arm:   "fa361932816eeedb29d08546108398ce97f9ad3032a5fbc27d71a1aaa4725c7c",
         intel: "b9ecde7d9b1a74494f3ee87bcf8ab62d0f5c5001dcd2b68a8f7bb944d8bbbeed"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
