cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5989"
  sha256 arm:   "1814f0e8b22cc6fb741ed5cdf968fdb4da6b6830e170da3d37895ff64773051a",
         intel: "638c13e230b302fe6d53381c4746382f7c2de84883e9e52cfbf9a0d31b34b111"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
