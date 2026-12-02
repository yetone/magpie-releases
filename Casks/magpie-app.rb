cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5336"
  sha256 arm:   "afd891303a5d58089bc2c5ae54e025979ba9402043c154c714be958fd7931f7a",
         intel: "ddcfc52a9ea8d73d02a0168fe06340a80802de4ea097bc45315b9ce14a734b12"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
