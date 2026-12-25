cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7573"
  sha256 arm:   "1b5b9565ab3465d47a6667b08bd28aee8bbfb013bff5dec9bd7924eed73ff458",
         intel: "2ff5d0700ce548ef065a1d5d1a7e324b19e1088aa84631b36d18f4ab90ffb208"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
