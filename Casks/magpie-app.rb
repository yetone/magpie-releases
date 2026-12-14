cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6474"
  sha256 arm:   "32f702112df2281d538b053e7e6418270a39dd6e5a396d69cbc3229005b1eb4f",
         intel: "7dde0dc1dfd1ac11d4df740211a835a4ff5a3e273781632221bec6ff2c34423b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
