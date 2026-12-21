cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7003"
  sha256 arm:   "784ef4021462ab1abbad7c683cc1292c48e45dce8f22d2648a180d2e5bd2c943",
         intel: "f5d782d5b1e5a3c591374e6a501b0f05062aa318917c4fa02bb51d88c40bf446"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
