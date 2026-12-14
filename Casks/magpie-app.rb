cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6462"
  sha256 arm:   "697472631dc87f10d14b1a2589559b162b3749d3139835986b0b2d3fe84c58f4",
         intel: "170c05fd13713f70c49e2fccbfd52db3df698e47442d7478fd664aff563ac102"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
