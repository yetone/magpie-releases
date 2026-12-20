cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6939"
  sha256 arm:   "a48c63e6b15c62825fb0423faf04fbb20c0eab028f09f06871a24f2687b85b08",
         intel: "a0d5e67e159094cbe20752380b6198be6b98e676367024173ec49ef787a07e4c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
