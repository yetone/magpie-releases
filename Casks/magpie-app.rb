cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8142"
  sha256 arm:   "bec22e231064a291d999333f8e85a4da2a25f13c0c429279ca7cf205139e5224",
         intel: "864714ca49695a9561903fcd168139f82f13b7300d5dad5be458f3a3790c03c8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
