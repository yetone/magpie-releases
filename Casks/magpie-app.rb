cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6154"
  sha256 arm:   "241810bf2eb835584ea26a3a2a726ec5e0d60b68f0644632b6542ac903bd4dfd",
         intel: "86c019139959ad2d68e83bc6d216ef35d6b7aa4d0ba10df27b48a3a26838b934"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
