cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8123"
  sha256 arm:   "5427c9466f481c9ee2415c71ca2467a721495b63dcc53a4db3b01aaa9e807636",
         intel: "be3d2f2194b1dd0bc2086d9fa07bd5656f6d3f359ab8a07f340b95e01516d03a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
