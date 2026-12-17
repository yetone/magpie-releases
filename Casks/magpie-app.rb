cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6646"
  sha256 arm:   "5c1975e8ad8b46c9d7ff10651bf2395718d22e0acff6d60ecfdcf823b7fe33c3",
         intel: "e7503b2d702b3dcd241765fb4de330ce79ccf9536375b3d41cf35be1235f1511"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
