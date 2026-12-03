cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5496"
  sha256 arm:   "1037ad28fa077620a376f51e727e2de81c01934c5ace2e1401169ed456725812",
         intel: "ce7996307f4c55ad0f3a1bbd236e0ff254b0a4d2ca8ea556ef3eb09edf092766"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
