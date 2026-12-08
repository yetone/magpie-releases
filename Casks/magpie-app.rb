cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5927"
  sha256 arm:   "54a9445c3b38d5d7992518b920075fee10a54ab6a8a3cefcf4733569a11474d8",
         intel: "cb78db506495de7f99279d9618314245d62f1c9545a38f6e991807e43ed05ac2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
