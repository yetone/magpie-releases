cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7077"
  sha256 arm:   "af2eeb7111e3d771cc99b894aec6d12f9a8a1fc35c0622ad29375bab4e202ecd",
         intel: "0c2b4f5c5b57a9363c8f63ef761f954e8e3146e5c3eb5c3dbd86b54131d5e2b4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
