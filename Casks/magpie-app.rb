cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7904"
  sha256 arm:   "b3e7b37be1d35f229c551a250e86f2192e8d226b1d2b3e0c4aafbe9f50561de0",
         intel: "aaee46ccb430cb0d7b7456b9000636e9fcee530e3d14339eb57b7e16229f706b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
