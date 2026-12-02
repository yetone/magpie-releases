cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5416"
  sha256 arm:   "b72fce10ab68aab5c7dff6eff7218a20d82c5c6033baede6473ff2cd008ccd8a",
         intel: "592a263a887c30476b6c5ec6bc9fe2b544af52164c1f446f11c69d31705e5f21"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
