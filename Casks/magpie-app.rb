cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6972"
  sha256 arm:   "48e344231075bd4a57a0b8044cec04551ff3fe90b30358985df6009dee0c7cff",
         intel: "535cc24151416bf5490867fdcf9b45f3178933366a5055e026a73f8174f44aea"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
