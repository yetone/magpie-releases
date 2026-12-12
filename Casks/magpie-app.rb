cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6289"
  sha256 arm:   "e096889bdc456873aefcef72668555e373cd55e1d25481dffa454d9dd1031c4b",
         intel: "636646c7b4f7db92caddcb1b8c673b41bed49e8b78467b56fbc443d420794c76"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
