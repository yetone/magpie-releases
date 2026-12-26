cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7769"
  sha256 arm:   "b1cdf37bdf3fa56403cb6b82dafdb0ac3b10d52bb7707243755d8f3178b78c35",
         intel: "5896455579d857fbb77526afe40484500f82f1aed984e3abc20bf230426d875c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
