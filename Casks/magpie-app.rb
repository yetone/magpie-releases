cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6122"
  sha256 arm:   "ffc2187870edac61cb1b3cadc57cdcf70e2f076e061c6c22a09391bcda4a17da",
         intel: "c3f16c882dc0f19452e9e89aced52bcb5a5560feb6317411bcd87e0049510325"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
