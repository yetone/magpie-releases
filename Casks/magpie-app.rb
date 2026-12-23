cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7174"
  sha256 arm:   "724fb9633ee01f5e07bc8115ebce852cdfc8e78ee58a8df8ae347e61293d037c",
         intel: "452e38570c363b25c681d6d2685df03198fb935e1b5c99c188a1bb6cc7552803"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
