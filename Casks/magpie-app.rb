cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7395"
  sha256 arm:   "44eb32f9d48de1b0a66e3e8b7bddf6b7ae3c9fd25ed2d29e13a5e04b3b1b337e",
         intel: "c5a441008e942ffca0e5b13bd4300d6dc8ade7594bf52c032b1211a4af174c3b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
