cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5856"
  sha256 arm:   "385e4ddec9c8fb072c8479c72006a9720a24d8d386adbff2df49b3ceb9c3d387",
         intel: "38e3f96eb7d5e864ee75679be80ce3d0be8f8a17c3857896f6c79813ece9ab61"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
