cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8145"
  sha256 arm:   "9825562f48aa2740ef2340fc6c49fe670eb0cc7d15279f67bbc5ad3efaea37fa",
         intel: "39b42c11a72f83f425d3fc102a4aa7c2ec1840a2793de6e6d176e5744e3f0e3b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
