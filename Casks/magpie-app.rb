cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8015"
  sha256 arm:   "2b0eeaa947292e3b72a97ae1c476272be6333bb19d951c13ea0350ffc9e4d6b3",
         intel: "217a26209ec7d721b8705ea90f0369d785e9314a54bb6d628c36cf296ae1c3ec"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
