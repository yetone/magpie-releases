cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6638"
  sha256 arm:   "3de6e5496406f764d4d6a4f403e0e12e91dadea5dc0f8ae35875fec4328f17f7",
         intel: "fb76dd9aaf121d23485a52e5217c1831f4490ff99c352deaf82f6b025a57f9d4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
