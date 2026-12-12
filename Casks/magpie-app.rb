cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6338"
  sha256 arm:   "385b00fc3b6f616787bda397f6cb19375742e89c8a4c724b1e68c92f0f20ca72",
         intel: "fdd1dcd594c6b5c70975ae05f1d1fa674698638f8e59c1be929c6a66e7dcafe0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
