cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7465"
  sha256 arm:   "74abd3624650f28cb933be8ecef3fecab1e6b67a6006d74e86c7a4d9ced71c8d",
         intel: "963c8fd8bcafece42174dd7d2f6debe1c1cf25b457b0f47f1da800953715bd3b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
