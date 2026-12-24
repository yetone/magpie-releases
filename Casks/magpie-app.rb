cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7476"
  sha256 arm:   "b1c26c76c3a8d33d33c5b9b933fcdd7f7ad755f65077afb9bec8c03c7fb9c296",
         intel: "56e47ec143e71eac4a1f903ad92f45c5d099dd71a532814548b6946593092808"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
