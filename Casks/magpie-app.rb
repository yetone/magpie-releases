cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5653"
  sha256 arm:   "2996fa0e88fd3b9b67dc5865b454aa011855b093a6976c738ad1a2b28749207f",
         intel: "f541ec86f14721808485a5edd0e75dd1264736c214f890c335a06cddcb21d023"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
