cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7711"
  sha256 arm:   "75d9c4e42d51464c3a6db9d30500a9c9224c7bac1d2919aadff652d5efe27e5d",
         intel: "55709cb65eb5db11a7156960292f9b2e2e6b9920516069f03b8a22a8eee4f5e5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
