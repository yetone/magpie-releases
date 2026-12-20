cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6898"
  sha256 arm:   "9a68029c21d2a65e6f90e39a4539161ac5944817ca23591a1d843742a488ba16",
         intel: "a4ee8b4c6fca291aface60ba56de8a4c2a68cef01ff9d8e2922aab8292fca284"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
