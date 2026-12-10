cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6145"
  sha256 arm:   "c2358215c8d9ccbae4621ac6eafb0cb5b5a9a1b1f9cd20ca535cab84d31baacc",
         intel: "dafb779f9ed16e2b6ff61a295297c2fae01d5255dff46469a3df74e21dd677aa"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
