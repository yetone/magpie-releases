cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6329"
  sha256 arm:   "711326bf1c126a0611ce00b2f70d2645ca8717f38b9ec0078d5e8d52f4f4daac",
         intel: "b3ceadab0eaefa85906f9816c4049e2b02a37950928452b3f28ba20224246828"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
