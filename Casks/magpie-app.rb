cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5162"
  sha256 arm:   "3ff30737cbba6e1b287db179b50219829d1375f1c9f654696ff28f5aabbd9504",
         intel: "f290a2cbd0f763a525600e216a5fab3d5d432a1a2ed3e10512347ede4fe21f52"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
