cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6377"
  sha256 arm:   "041c8c0a8a0ec5e8506bcb47b6ea0e776aadac4794d32b2134e5bfd827f9c36d",
         intel: "6ac1f7e1a0e1ed526bd8071ffccfa4783bf42d3af4339263a28742b086085dbb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
