cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5482"
  sha256 arm:   "f16e9fcf16d84cb0cb557fb2c95210389996b90abd126ea612a596775e7bb841",
         intel: "d24efd4f62ce1165e1b8e0ac8ecf084a3dcf4743aa228d53ee482e0e74367e41"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
