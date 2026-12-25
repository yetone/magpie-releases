cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7568"
  sha256 arm:   "54a7e6dcfbebcbccb4d272dea74a3684562ace9d85f838f762de929aa205ffe9",
         intel: "9352b57a96ac080d9b3bb2433cfc8b99f86c1ed0f54b8f04133507d08ca2ef56"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
