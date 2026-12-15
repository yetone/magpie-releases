cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6492"
  sha256 arm:   "7b5c3fbc9841ae9d92ff9d892ce3175e49b8b0b1c5859e7c6bcacf63f4b9dda7",
         intel: "da84c1f27aa1e5f22d07dfecfefbc511f26a732ce015660328faed4d91fd2db1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
