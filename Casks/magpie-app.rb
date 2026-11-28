cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5057"
  sha256 arm:   "d5f7d8ca62124e97161658eb427e03aa86ab11882a4a4b2f86e34adeed07320a",
         intel: "f19adc209d77bc41abebdef5f4a0b942467e7bbeb1a5b085a8e01baad968770d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
