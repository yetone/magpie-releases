cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5962"
  sha256 arm:   "b56bae276e8efbf6f20bd3187b882e2007297b772a0d96e78b02984838b8efd5",
         intel: "0dc808ccff5da3fac6aa3e8ee843eee49acae5391124272d0d8dc41c787afd08"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
