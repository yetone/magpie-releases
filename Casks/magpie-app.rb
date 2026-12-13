cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6346"
  sha256 arm:   "fb49e1beaa52014c768640c2e709e391bbc5e9921a6c66b8dc9bb3eeadde1446",
         intel: "48142029d7d69b728444250fd34bc3aa1aee3d137b07c7ff82928a2c9660969a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
