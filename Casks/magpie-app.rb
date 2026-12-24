cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7456"
  sha256 arm:   "c608dd8d7c810a5f2acbc707f009add4317c86cc966a77572c0f72d22a41a633",
         intel: "9fce26dfb1d45612685640340c586ac861eb6fac3170d6a97128c08902f15590"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
