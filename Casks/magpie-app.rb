cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7059"
  sha256 arm:   "0af4dc0943fe8ef1c3ebc8ce653afbf66f8ddf581dca9c3c12c12f182f62cd2f",
         intel: "a3e0b6ae63b002d61feb963e747e223aaf53d99c3887099a8c875d65d7f9c271"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
