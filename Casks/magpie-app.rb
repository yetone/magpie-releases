cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7666"
  sha256 arm:   "c13d00068ac35d0b87b8b85517bb3bd31a04178d01522ba575c154cbbb197e18",
         intel: "7d31eb65dceacf5b4df465d0119dc398743a996cda11e8567dae8488ffd4e46f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
