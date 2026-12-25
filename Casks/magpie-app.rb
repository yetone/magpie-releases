cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7660"
  sha256 arm:   "8a1e263650dd90c49af63923ac3139133767610b6fb4f46acc43596f94fd95f8",
         intel: "197f6f2f235c68d34833c0c2c4e993f41711d5c0e45994f7fc7c994d32d5075c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
