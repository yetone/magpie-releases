cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6284"
  sha256 arm:   "a5e3188d1508809adfe868e0323c411ed536fcfd09efa4bda1c8fb0a6cf3e6e9",
         intel: "0bc7d4136c9f0e352f353c2cadc27c5d29236ac69f9086ebb761d0ebf952a884"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
