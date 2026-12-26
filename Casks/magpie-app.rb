cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7768"
  sha256 arm:   "01f62e1497280cb95129f3afc37f84f1a02386f86abff57d5ae51a0eb225454d",
         intel: "b0f7884f4bf0b182a381fa27325733de09592b4243e2bdef1ec4547001c31115"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
