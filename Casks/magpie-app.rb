cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8038"
  sha256 arm:   "870eebf2d3ef709b526b0c6e05203bec6105a2301bfbc857be1f6450865bc262",
         intel: "60bddd7d9750478662fb9ee03e519757532f9795a0c2dd23e380c8dc8e81f764"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
