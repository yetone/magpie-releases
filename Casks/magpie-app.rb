cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6726"
  sha256 arm:   "d1258e83aeca7f37f5079c9360892961fd0e2344097fce13fa3fbf0eca8f1eae",
         intel: "a19771409a37411d9e5de66a3e6641970105e240d05b3e8b160d9a2c525e623a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
