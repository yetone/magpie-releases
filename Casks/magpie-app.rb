cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7027"
  sha256 arm:   "eff99dc0f3a22be71782e90435e939587adcb2aa21d4a9493b12dfe3b24ef381",
         intel: "1d3d56e64ae671bda2b308f76acf232b0dc2d4b41760244cdde595a07bb4fd85"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
