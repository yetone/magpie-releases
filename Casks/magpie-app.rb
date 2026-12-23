cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7286"
  sha256 arm:   "7d63201f5b484a9f57d48b699af711f54a4bffa4681650a1ef07cf6d1cae4193",
         intel: "bb62b4c8c05c7892fc7d980855506a1a8bad3eb6091908b0267ad2a8ca86952b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
