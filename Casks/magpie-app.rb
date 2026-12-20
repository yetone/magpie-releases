cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6983"
  sha256 arm:   "0ab28116a850364649fc1804a0963736e7dfac2b327e451c65611c8724661aa1",
         intel: "c124c87685abeaf53091bde563f5750046b79ad54470b0d79a9c93aa0abc68d6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
