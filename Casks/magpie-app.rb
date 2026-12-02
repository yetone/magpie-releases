cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5340"
  sha256 arm:   "4d3b5435117215139224a2c131a82ac088684224de8a976e75dff875139baf68",
         intel: "ee4282f7f2523ed3377ffce4a92b459f5fedbc63bdf1e526fb78b49e282b2a90"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
