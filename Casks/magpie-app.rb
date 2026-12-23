cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7232"
  sha256 arm:   "5842dc44aec57e3162549117bdaf15670e2d85ce98ddc9456036dc24af51bb49",
         intel: "9418ab8a8842e4f573dffb857f98acbad1f126fad23b97ff02015186e4fb5193"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
