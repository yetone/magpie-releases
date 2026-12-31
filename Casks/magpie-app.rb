cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8098"
  sha256 arm:   "ed8e8c88ed434189333a6dfd068b21f04d695b3c7ed053f161184081084ba4b3",
         intel: "e44af503a92d54de379456072f362f38ad3d6fa8b09e895758d4b99c9c61394d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
