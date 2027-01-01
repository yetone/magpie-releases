cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8195"
  sha256 arm:   "52f70d79d3d526cdaf49f2d6d264a99b130863445cbaa8a0204e969b0071c5b7",
         intel: "b53d132055a204cf439b4c6a6e4376f763e97bed5185c4804cf9e182be367f81"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
