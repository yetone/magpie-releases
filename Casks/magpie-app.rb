cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7578"
  sha256 arm:   "48de5d742b84e173051f063a62bbc19a99e8680be57ca944900a0f1382c1dc1d",
         intel: "5fab067375665e08eaf5c50a2f0de7603c2ae3dfd1af39afe45b982df83387bc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
