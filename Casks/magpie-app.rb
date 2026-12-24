cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7404"
  sha256 arm:   "5d597c71293ed98ca5ac6cc378cab618584640fcfba7b7c7ab4eada6914e544f",
         intel: "f5fab24be300227b17694458c9099e0ae62ea323330c23a8b2eb6fe02e6da4f3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
