cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6928"
  sha256 arm:   "b75debd956d996ccc9547578dc0ab6569c8aa4a0fa4ece9ee7d6b20977b268b4",
         intel: "f5f23ae8fc7ae36199507507a99150d2249efc46b613014c3bfddf0c2463aaed"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
