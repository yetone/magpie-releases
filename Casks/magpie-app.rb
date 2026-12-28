cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7927"
  sha256 arm:   "7cc3ebbf109a0742901bad1c28c25da61bc0acc73835d674a5a593a707a2c237",
         intel: "a4bf8d47d63cd8e2a003f216fc7ec07625e631c2547f9cff3062670a1791ffa1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
