cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7841"
  sha256 arm:   "b1db29340359f8da7fc6ef63b6fd5501a57465995fb882c6843dc519e7d767db",
         intel: "166c0edab5d45864b4cd80c64b2aee0dc8ab6c50ab7638dbb3e9914bdb54611c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
