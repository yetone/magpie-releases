cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6419"
  sha256 arm:   "e05778e3cd6f4b318bb3d186289b1275aa19c8fe1496b62e959a89f95f756295",
         intel: "b77594ea6d158b2546b16526c3b3707870d0da8335ab5c1f5f2d799c59f941a4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
