cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7830"
  sha256 arm:   "19977694a0c8a08a2196f1e7b378ad3939f2f8400ad21a11912d1a2fc16d3587",
         intel: "41843cefa1bd330731a0c4e9cb980ed89f3d12ac102583785740781cbcd4712e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
