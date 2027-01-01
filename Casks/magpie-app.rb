cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8188"
  sha256 arm:   "3fe3ab9dd77ec7cbd606b6916ff7f778251d663384e10a0d4f8bacef22a19f82",
         intel: "1a4c3f3f045e7ee9d6fae045d34c3c1bbe12ebc89d64e8f2d7b77064a14dcb48"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
