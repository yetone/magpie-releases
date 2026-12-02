cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5400"
  sha256 arm:   "d5d46e0bcac7b1a564036a4021736b08d007a76ec35109ca03928ed53fa6f5e6",
         intel: "8ca51a8d8b1ffadd324652997a309be7fd163044848441c3ad4a324df183e25b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
