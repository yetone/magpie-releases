cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6677"
  sha256 arm:   "316302bb733b4123c883d9c00b08ca4ca54a69b9e4dd60fe2febf4311f914bb1",
         intel: "ecfcb988d92958442f80dbcec94169f0caed72777bf58d766ce173d8a71e4f8c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
