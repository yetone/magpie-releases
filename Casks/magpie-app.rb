cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6947"
  sha256 arm:   "0dc8fd81d7449672a6e870b942a7505d01d99df97fb7599676d6e35e2c4e43fb",
         intel: "473b65f73bc0fee71466de3d82e58fac1ebf5b36d4d29f0c0f49bc3f393af18a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
