cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6310"
  sha256 arm:   "c2f7621e27e0fc670e22ded002ee304ffd7a8d6722b642a3f0d224ae2195169d",
         intel: "3b0b96e504e517ab29908c01d5486c5c714c8c747eee59fe7c32379fd65bd2ec"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
