cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6428"
  sha256 arm:   "292ed52282464009a567bfe00c9435fa740e01f25f1b58754ae78b9721501c3d",
         intel: "adceaf160b516f6a540d3d12de68e389e3282d937885c089e3b4310650b9c326"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
