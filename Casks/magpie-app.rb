cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5964"
  sha256 arm:   "36f45f49d2dd8549fc50f984a021d230c2f2934d5247a2cb5bbd35b0401b8a73",
         intel: "f2663bf1ded1bf998e8e8ea7471ed316925f147c7977e3fc1251af27ed0ce57d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
