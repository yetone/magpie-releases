cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7798"
  sha256 arm:   "904f14f35c85cad47f0f9c81621d534675651a60fa0325319e76ec1f4d282760",
         intel: "e738ec59fa1c5bdf70d1c6a3c14acf05c1ec048a523544d82019d91863e5e210"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
