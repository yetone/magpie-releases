cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7678"
  sha256 arm:   "7d74c5d06eea314d7fcd2765b9a35b01fc058f5dde3b4077e89aa708b5ba04df",
         intel: "3769392fd66ea5167be0fcdfeb11bef1f0f1e40701a51ca457491e369dff5bca"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
