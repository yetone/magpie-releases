cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7356"
  sha256 arm:   "cefcc79755a67e9b6d8d32141a13c81d4f9d7ea1fb578a19637165b31cc4046b",
         intel: "17c7ec00dcc4bf9e418df2677e8f81c5ea01977bc84c5ae905afc205dc70863e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
