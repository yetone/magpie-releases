cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5620"
  sha256 arm:   "c0be41041d15f946b3af0142189ce069e1c5681a5c66f717bfea21a3ac3e0c12",
         intel: "40dd1ed36e7a49df86a95cd2b317f47824195d52f0e7e25406ccbe1b84e8f955"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
