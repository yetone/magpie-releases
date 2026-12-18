cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6670"
  sha256 arm:   "6b3eaa44a0ffbbb1f22288c9d37b1fa99ab8ab543aec06e04d21eaa3b8ea018f",
         intel: "5586a7a1b920210fa635de6e2ec677c90973499ca9bd98a52d665d1433e47621"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
