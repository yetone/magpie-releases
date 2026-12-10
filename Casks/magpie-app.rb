cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6065"
  sha256 arm:   "60b1bcb16c9434b7db8f6fb7953dff2be77bf7049b239d8d31309e936a23d220",
         intel: "0855ca6f3636e4c1726c3fe0cd3e4c50ee510f7332a1d774a08b183ba7cda4c8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
