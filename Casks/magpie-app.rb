cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5287"
  sha256 arm:   "c3bfbe3f4e2cbf8b69723ccdf48768322e2b17d7e218c4bb8984fc7e85b66df5",
         intel: "c801ac9c56f0e0f912331aad11f4d4f1a0e88daa3deb728cac4b879d255f2f6c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
