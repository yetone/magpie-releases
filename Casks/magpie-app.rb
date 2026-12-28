cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7893"
  sha256 arm:   "35e7613b6f783c531f923f02b9fbbfbb69351b817eca9a92f2ae4575e33bebd9",
         intel: "7fa0c1af50d8ec5d8b5aeb4c36cdb76d7126b56783bb46a62b83d2373ce01f7b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
