cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6235"
  sha256 arm:   "03e4c8fe97eb25e206457a1853b892a1a6197fd03ad413992d6ab2777d9737f2",
         intel: "61b981c7d0674bd44ad51d8e3acacde9dc2e75584b0bda6b0bf35661d4735dff"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
