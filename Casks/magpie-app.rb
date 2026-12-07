cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5912"
  sha256 arm:   "ac66b4dc97043c9df8a8922d57c25027ae5d1bdea24a95671ff7d0ddc4202348",
         intel: "c4710ab1db8ddf61a9bc88e87d7828b1d30fe5897687691249a62cb267fdd617"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
