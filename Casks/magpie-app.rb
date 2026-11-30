cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5228"
  sha256 arm:   "9e7b2fb35758bd1b6cac0bbd96ad48745c68001c6e0bcb2dc2e0775347286a01",
         intel: "6e9e08692e38c72c70eb636788b9edc9c9290741400d5606c42b9ee97b536e2c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
