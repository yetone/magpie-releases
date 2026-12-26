cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7793"
  sha256 arm:   "f941139a3c4a17ef698b4e6688c949114e09099655ec72be594fd0cb6f0e440f",
         intel: "8ed321722bd44c5b7f3d42e0f40253ea768e4987eea0372e36fb9c3d1005ccd3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
