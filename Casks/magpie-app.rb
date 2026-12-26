cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7716"
  sha256 arm:   "a7399d029fce54a04a32ab55774ff71189cbec36fa441b8dc58a3911efdf4be5",
         intel: "c7769d2a92d0c4f4076dc294c003e9be3b7acbcc0a08d88bde797da66e5e44fa"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
