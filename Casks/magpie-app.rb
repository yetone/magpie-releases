cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5324"
  sha256 arm:   "8d6f446aae53b0f0879946aea61d0094288b6a30bfab244cf2fa43a61c0943a1",
         intel: "5982a3c4563c25bf550cc163d7797bb8ebc110bf208bbea16011b9c8666e73ab"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
