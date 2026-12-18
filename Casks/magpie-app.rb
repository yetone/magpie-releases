cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6669"
  sha256 arm:   "f27a0e3410f937959086429da3c16a799de0ff2799a856960aa5b344df3aa86c",
         intel: "75c29131ac6528417c32e4cbcad2d2ce5f39406210984370fcf797a4b6792b24"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
