cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7609"
  sha256 arm:   "4959941c1e212dcfb016589f71c693bb81849b5fb7f10b24119203a8c532fc9a",
         intel: "7636e85a299d969356dd6af72459c5de3403b0df7fe83efae2e584f0fa26999b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
