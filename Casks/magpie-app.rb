cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6794"
  sha256 arm:   "301bf14e3663f00dc6dfb8883ddcd8b98ced2d8254e091b1d5e9a0e015c98993",
         intel: "9aef6f643caa6d831a2af363b6ec45ba70edfb33c322c0f5e3e016e944268c97"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
