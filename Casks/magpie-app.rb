cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6151"
  sha256 arm:   "c4dd764fa80637f322ed3640643d897a18b85a257851ae5c0ca5b20a605ed20d",
         intel: "6884d924515da5c80ee152365902465e1a2965e862dc7c117b074b3b46d4ea2b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
