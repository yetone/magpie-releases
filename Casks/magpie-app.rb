cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6727"
  sha256 arm:   "fd35626b790c9f42adcf324c14d66a68b711bf4285c28fa50e28461a6f59f50d",
         intel: "dc8ae0cba8095b88a78e95747659b9fd5b3c3db1ce18f760da73c073e851c3a0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
