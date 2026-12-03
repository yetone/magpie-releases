cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5470"
  sha256 arm:   "2f6e48eb3a068f3f81c83567e1c82736a3a9b657d88fb303dd0f9ada75e483b8",
         intel: "2a651f6935ad8a26219369d8e33a126bf7bc7e8318480573993b249bb70d8d93"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
