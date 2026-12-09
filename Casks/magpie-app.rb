cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6039"
  sha256 arm:   "17f12485befed019fb3d76949869ece994e3d34c402a599bcd992c30fa23ae11",
         intel: "010eb1f68c664189c941adaee20e7dcfd3725989361af9e8263ed93b549e25c1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
