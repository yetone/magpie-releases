cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6176"
  sha256 arm:   "ef26825b3fe17c9024d7b2a556452f9b369db375e0583eb59bc4301212856340",
         intel: "40f5a8cc4cefe5c25ddc24bbe2d3f501d44fd8e589bb700bd249d6a90f71b069"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
