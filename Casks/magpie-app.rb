cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5431"
  sha256 arm:   "80a1a61b5e94f05d95698a1018a2ebf36ecedeff030f4da6e9864cde8ac32c09",
         intel: "affd863a1edccaa385146c3c195db85dc3cdafeaf97351939b68cbdbf52d2c01"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
