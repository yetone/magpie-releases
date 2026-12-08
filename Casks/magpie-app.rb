cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5945"
  sha256 arm:   "63863a2c1a5585d4383255537fb0ff68f22ee3f03b4423ed85a4a9166f7236f3",
         intel: "802b402e41a29a20d6a4728a573b808ab425e9e4dbdef1b68f1ba91b22fe6810"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
