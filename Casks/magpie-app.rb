cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6715"
  sha256 arm:   "e3b9f8cc29f638c5f1e4385b2b153981cac8264fbbd3a0c542ef6122519aa8cb",
         intel: "882d250d224d08e4f878014ba005544a4f0936ab0c4bbb31e812ffc29b58b3b3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
