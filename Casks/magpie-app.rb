cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5804"
  sha256 arm:   "1b26340f79e4b3a5c68a31de79ff1a1e22a2e51298d2a1b1fc95d00834a0e18b",
         intel: "0a1f6d89b780a0e0fe23ce93a52f2b8aefb37eaff6ff56c7f5045beda0fd1aba"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
