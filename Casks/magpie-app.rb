cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7598"
  sha256 arm:   "798558197601b471c01ebe7a44d523eef6482b64e5bea768a8df2ec142d866ca",
         intel: "8bc6dd04ea09b10a6a666bbbf6d3f4f69780fb9987fb51ed02da88d1d001b8eb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
