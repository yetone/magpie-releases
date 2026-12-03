cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5503"
  sha256 arm:   "6d7ed9729d7d66fcfe12e503bb290de3d13b17d8185b82a93dd53708faa59714",
         intel: "047c3d425bc2d39cf36481b0defb29d9fcb98929643b6858b98079ce12964cd1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
