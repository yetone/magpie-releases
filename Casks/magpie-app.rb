cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7766"
  sha256 arm:   "1c5a74e3e92c3193f25743833f0fbbf21e7a8c79616b3665bce3335b223b44e4",
         intel: "3345f24dbcd343c53e883da54a84e3b44a47c9cd320080ff1d267fa3904f1db7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
