cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5466"
  sha256 arm:   "5c3a55ce2d27908e36edbf0394cb39a4b8fb8742f701051d2d538bc43460a385",
         intel: "e1ce94838bba287ab4aa5d13f005fdf1cabb2544a9f706ca9d9efe34e6ea2989"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
