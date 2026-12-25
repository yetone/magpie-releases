cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7655"
  sha256 arm:   "5d69c43aea7fc04c71e1face88cff311dbf01204cd498228c42062e583594773",
         intel: "4e08ebadb8beeca2c9c9e266f521832af7fcec890b233c9878e36f49064a1ef2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
