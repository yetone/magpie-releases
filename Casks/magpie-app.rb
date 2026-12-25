cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7654"
  sha256 arm:   "fa12f6ada5fd87e2f7ec899a9c26bbea3f0a85ac00d8d6883e58d40391935660",
         intel: "fd6e3811346417a503a2604151d3ddd3799fd0065225421937137b7046737042"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
