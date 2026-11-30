cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5178"
  sha256 arm:   "fc31c7d7bb9a14e8d130af0e4b8c64eb45f3a8218de84173a9eaa318389c6513",
         intel: "d30e229f8c1d1c1ebf1db65b8cf276bca8618cd9860c84681e59967e83d6f06b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
