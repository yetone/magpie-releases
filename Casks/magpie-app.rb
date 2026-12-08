cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5937"
  sha256 arm:   "6bfe13466ab9d4072b5c2cd83b64b90982bdf31e89d707dcdfabd688ea9f6358",
         intel: "1ef5f38d0b7d7f77a27c54728d7990d7044e45a114801f093886afec6285e9de"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
