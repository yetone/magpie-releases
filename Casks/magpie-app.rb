cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7397"
  sha256 arm:   "bd983250219ef3c6de39ea86974cdea74bcad1d630363601b9ee7439def2792a",
         intel: "b243856a388dc8e8bd8039209eff67b3b98d40b94a3da546397b18f4c7cf5b65"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
