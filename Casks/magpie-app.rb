cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7532"
  sha256 arm:   "cc1e1d41235e52416b9ee5e87a16034f2198fdea083c9f4831efcf7843f295ea",
         intel: "214bb2b124b746f808a1a32f03dd4826a30405742b26e89db521e67993d71774"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
