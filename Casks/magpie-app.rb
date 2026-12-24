cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7539"
  sha256 arm:   "87da01ddd6a8979628afb8f6411fa9fa0c1a6d3061269b5876c1f8cb9d3d7bee",
         intel: "325484e93664fefad41ff40c616a55768bc46c86021d9c1305a6b41ddc568ec7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
