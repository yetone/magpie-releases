cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5570"
  sha256 arm:   "46913cfebe71c7e1fba3b683433a773190d3f03bd7bef12a50a2d9f4fd36f9ba",
         intel: "b43a77385dc0918f6140473fafedac0c0d2660635b54545fe00d036d3ade8a6d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
