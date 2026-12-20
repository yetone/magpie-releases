cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6855"
  sha256 arm:   "268721227e65edc54532d30336cf065d70ec3071c77ae713c23e59ea2a6bd202",
         intel: "237879a000f575d91b640c74ed01980775431227233c84767466c42829dfee94"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
