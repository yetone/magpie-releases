cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6343"
  sha256 arm:   "ade81fbf232d7f47307a36c11822fe72b91239755b715d58780e1ec30934d2ce",
         intel: "60d1a1a720be1d708d072c59ae908b8870626504b24f007735fce8a6c1ea69e3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
