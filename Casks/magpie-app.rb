cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5201"
  sha256 arm:   "7c46b67981363cef4c8157577be0799a726ffc069904eea9b95dbce60ce95028",
         intel: "3e8d4dbda25453c882828f5b7572a501b64a335a8d37b7d7fc522be36badf606"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
