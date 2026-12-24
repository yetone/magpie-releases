cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7392"
  sha256 arm:   "40cee6c81bc27d624f1e40a7f97293e3929bf475942223ca96717639f1fb1c1a",
         intel: "1e3b5645479429b4968e444d66b4ee72ee2a186fb0107765c1b4e3675392fa8a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
