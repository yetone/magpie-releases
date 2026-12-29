cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7976"
  sha256 arm:   "1594883c5c130ba2a1232eacf3d5aad18678abfa22d9f83846c2d7e65daee5ea",
         intel: "6b5249070e26538ceddda5f56d87c4b1a553f57fc1f8e423eee55027a12a6299"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
