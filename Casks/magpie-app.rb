cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6185"
  sha256 arm:   "f36de48227f92dc51e5af3eadaa96e0eec5b053bd9fb6cee34dc4395edd3f7d8",
         intel: "ac3d69c242b12bcb6f5fc84f0583d32bdef21db7bb65419b9836d1712a649486"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
