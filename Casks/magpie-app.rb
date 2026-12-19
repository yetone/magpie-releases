cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6825"
  sha256 arm:   "c98b45af7b92bcbfa93ce7e82fc5e9a045abbcfb630eed1e3d7707dad961a01a",
         intel: "1901be6b3287c8ca5cb3ead62a6d53221c96bbd8a95d580bc5697d8dc37ec554"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
