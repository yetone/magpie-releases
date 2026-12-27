cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7889"
  sha256 arm:   "615e796cda80cfcba691a495e3be44f2d491852984834f8189b32174b73b1cfa",
         intel: "b25bd452d9e6e31b148ad159fb29e4c892d82ceb3134a66b9f75eb295f40086d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
