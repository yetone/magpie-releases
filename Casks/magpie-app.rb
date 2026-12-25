cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7658"
  sha256 arm:   "2e4c636c7f5695289d5a6002f3e87947b913b04019be5d5b6347a5ac24473170",
         intel: "39ee9c1c17b20220802184b461c87978540e0b88ca4190b2f5e8d96f9df6c8a8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
