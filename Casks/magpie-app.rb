cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8271"
  sha256 arm:   "7f48df7add1087e6b1a71bacb10b501c110bf201ebd1acdc6688554ccd251392",
         intel: "8e997c7c009776a9a182b4fa890f8a22a093c9c7f6d1c9a8748dea96146d0f1a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
