cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6723"
  sha256 arm:   "717bec942ccd9b6eb732e1c5eb9438d194f6b3c49b902397acc676e658007d48",
         intel: "e80861daff902a53a09bc71c86450f2d802c47daafabd6b3b3e00ebbfb582379"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
