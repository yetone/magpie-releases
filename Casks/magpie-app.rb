cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7810"
  sha256 arm:   "ea5f71f1d6a3a238920886fa178eb07b193730f9b5be9070264ca08878b930b9",
         intel: "0ae8634a76a3100b56fcdd6df4b01cc27551778e379010f78de9015eabb96acd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
