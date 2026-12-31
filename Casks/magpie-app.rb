cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8120"
  sha256 arm:   "c3c51b8f3f0829f6a7fe4f58ec33e2b9c262dbd4d14d5454047a7635c6e26442",
         intel: "ce3c3530acdae9b3b65f1a7c17725e86847d77713aa756e4cbc1937659ec0755"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
