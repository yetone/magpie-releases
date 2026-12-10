cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6073"
  sha256 arm:   "add84863e279e45fdefa3de44e3616fa8df171af35e9ede25bcdc588a3571960",
         intel: "bd6f6d0b548b14ae5fd97af62e596e6815a7e92a5982461fd9772239281ccc76"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
