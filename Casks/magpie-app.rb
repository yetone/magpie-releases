cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8127"
  sha256 arm:   "e1c066077eca9651cf9237f6c62d3d6142f4d2a7cfe15c10d2b4542fba129dbd",
         intel: "fa422e33db6c12bf78a216282eb24aaa50d4d7afbaf34b78f7e7c0615783a8dd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
