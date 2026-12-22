cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7121"
  sha256 arm:   "fc629e713c969c35429657748e80c1d2c1cd08ec285a5b16f031b72abb573166",
         intel: "cff95a8736f9b2408380e8995f0c4da44f6405c501569d3d01bdd6384ee1f762"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
