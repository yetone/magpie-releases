cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5297"
  sha256 arm:   "db7e72f20604dda0ddc226e2283ea3d59b1ee1e44ce38a0c7f48ee4cba63604a",
         intel: "b9c8c40369449b27e4f22216b319f5dd06da8b9fe1e67befbd32b514c51641c8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
