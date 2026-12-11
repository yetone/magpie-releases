cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6253"
  sha256 arm:   "f87423aee61240bf7d8743acc12ca0756fd5c9286f10c324dc0402d53ecbf2a3",
         intel: "353a48683301c10f03048061ad3b2e6483497b7d0aedd40db0ff6681b22d5a5a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
