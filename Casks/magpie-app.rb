cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5360"
  sha256 arm:   "395067029fd823448ed70429d6528fe6e4c027909857996873f214d7079ba01b",
         intel: "5ba101b9ce023dfec9c5190fe19a397776b3c89be1ba363642e1432dfc75fcf2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
