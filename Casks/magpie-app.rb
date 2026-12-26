cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7721"
  sha256 arm:   "54ffff71aab7d5c0ef4eff417a2ed9195742fbf11e4718e94a934199a8d4a90c",
         intel: "2cc3aca7612a4c2ec981258f0df573b0f811236a3e8cd3db9cb1dee3be4281f3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
