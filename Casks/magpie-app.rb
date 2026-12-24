cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7334"
  sha256 arm:   "41afa56a132ecd5778560d340c1c893ec871f013ba3fa524da9528e28a9758ad",
         intel: "25cf01fd61efc802382ae9166893e81ef4cdd93f6e509269298bfb4be7dd0877"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
