cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5628"
  sha256 arm:   "41393c5b6ddf33733ee5a50cc9128349dbc3989f1ca585095e48b6fc7727f8b3",
         intel: "93e3cf214fde890d6072c2b712e0a6be8f1dd192d187b8b62a1f4c42e4ab4f2a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
