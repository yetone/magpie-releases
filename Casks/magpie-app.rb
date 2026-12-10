cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6097"
  sha256 arm:   "c0061d8637d691e6e624ba1ec22c2ad0f4c680ce306aa36ea0a778687662aca1",
         intel: "83478f08c10e252c742fb046f8487b3dd782ed22eab4d3caf32899dbd34a7ac6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
