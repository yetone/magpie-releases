cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7079"
  sha256 arm:   "72290739a17417ed6dc04fea5a706fad7b67e6cad5024c1e67ca9ba3d05a2293",
         intel: "067f23ccc774175424b540f3f01b1a689207427507b6a1f6ff4cfc5f90bf755c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
