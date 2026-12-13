cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6408"
  sha256 arm:   "9454232ea51a54b98346569aaeffe67aa8811f7a9c933264fab7b9f5cfd17d37",
         intel: "16b5edc04d8017691b88f2f30e2acb02ad44d94504ab45208a897cada93006a8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
