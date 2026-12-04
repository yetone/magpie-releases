cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5608"
  sha256 arm:   "cd3a1a75ae3dfdbc26b286fa06518c458e4fe70910d021e5e0ca657cc88ed860",
         intel: "d53f84cb72ca0ec42bf56695f5ed5f80563a6d37fb37db30dbca77b36877258b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
