cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7576"
  sha256 arm:   "4761be6eabed5c14d94b7946c4265cff33d76d78be9021d5adf8db928940a549",
         intel: "eb5a4bbe4df2458700d0c4df3cb1a5574afe993f1bea2561a3781d2cca04ce48"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
