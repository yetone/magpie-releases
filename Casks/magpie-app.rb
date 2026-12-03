cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5465"
  sha256 arm:   "a9c2db646948e58afc388983dfc11de07eff807c8010552e53d794373cb3b1ac",
         intel: "13924810b558e9dee1beac57b26a8424528aec65d9929731b7484e5c8b02bca1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
