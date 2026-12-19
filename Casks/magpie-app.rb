cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6776"
  sha256 arm:   "879c3d9c92f06ec43a1f637a2903a76b146fba195d7b5c996054efa4db6f9df4",
         intel: "c325564ed9e4362daae6cbc9cc0ce106fd8f9eaf901087427f8bdbb1281890d9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
