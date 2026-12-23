cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7181"
  sha256 arm:   "681822d75cc7d380b7d65c134a9bc7c27210f3ccf0819fbab6257168e0b4d81b",
         intel: "460228a903b1341cfdfee3f8c4702ef9c3e8d036e00ca23162709ab2ce031843"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
