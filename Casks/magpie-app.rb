cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6277"
  sha256 arm:   "23412de05aace670b4ce132774128e20975bfc2e8db67a5a26a832a875920bd5",
         intel: "34a4e17d4659987edc70bac8b402d739902f54847dcdd5d918fb6e41a10a7b67"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
