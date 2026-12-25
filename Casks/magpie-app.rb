cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7669"
  sha256 arm:   "ba74118346e80cc93df13ffd4b54c0e4cc042c7398a6efd62533bef7ff31fd02",
         intel: "da65191e62b0a1a371c6cf1f7bb6ee98da2f646a26167ecebf71af0683bedecb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
