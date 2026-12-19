cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6757"
  sha256 arm:   "bf7cd5f43b7def7d30d49faee4e33c395c1e902cd1f3895ffffd8786db5c17c9",
         intel: "8d1d55692074356819f516e57146a7e427129c187ffb7c4f3dcb5d97efd4625b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
