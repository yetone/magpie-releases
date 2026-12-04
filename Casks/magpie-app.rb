cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5634"
  sha256 arm:   "6bf2bd6d0f3fb0dfd13b2a31ceb5fafc611ef47ec26a09504d2c459eeaadbe7e",
         intel: "f9fa3de54a64fd9c608029a469508234b101343bbfeea2575c8273086e99d115"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
