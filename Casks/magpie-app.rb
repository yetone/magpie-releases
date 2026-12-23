cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7148"
  sha256 arm:   "274fa0b43a2a82ce8717cd2ae911ecddd791473af4706a20374b4c943ec4385e",
         intel: "8fea37b6e0cf8630a9dae73a7efa5c190d6294d9d1f669df25ba1771e4808b4a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
