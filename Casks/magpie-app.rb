cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6101"
  sha256 arm:   "44aef1fc784008f6d44263c54e0e2d23e8b0b61cf35d4ac7fa33e78028d5b0b7",
         intel: "a1efec8ad7ac8a361245ef54a9ec3a5c28c4c13c18ba4eade86054b71334857d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
