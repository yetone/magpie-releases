cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7856"
  sha256 arm:   "cd40b71c4d4d388f31a4e3d19a7ea608ee1185ca08496677ae7987cb62a29924",
         intel: "52550d8285699e6d2ede61775c8b4acc7bc0a5990cd8f01a602d49150d6a82a7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
