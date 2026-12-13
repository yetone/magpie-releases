cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6372"
  sha256 arm:   "392805b4ea1e221171cb7cf8f1633191b7da1dc2d9985646acc29dd6de7ec040",
         intel: "5635bb3337242548c16f801ddf6a13ee179055daedaa55194c5c46778806b13e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
