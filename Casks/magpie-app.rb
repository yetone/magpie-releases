cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7290"
  sha256 arm:   "5556485e95e5338932d29ef0de7099ce42f4ceb60c1f46ebb76f90168047db4a",
         intel: "c91afbeb8bc0dd78387409d9d9a702919dd8a639d1b4e5559390e484e082eb07"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
