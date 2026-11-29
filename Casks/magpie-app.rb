cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5068"
  sha256 arm:   "eeba23a1a7773128060b56f1c718aa9921c1c5a1d30363fc8857f5e2c32c8bdd",
         intel: "8b219bd7d732d4aaaf1bd58be59edf9f186f6fbe8cb34911de45d06c942b272e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
