cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6439"
  sha256 arm:   "92836283cb2838ca8e1525a8537d27bf9b29225026a5edb331ab72b76af31eb7",
         intel: "eeb6f859842f2099a0176759c72d9e31283e82bb0754762422a195a4357caea8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
