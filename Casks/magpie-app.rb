cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6862"
  sha256 arm:   "4a682087367b319feb0130558817f137f667d7b69947607ded226153b30f0f28",
         intel: "550028cf12de9ea6209bffebba1ec5279f9c866db50a51ecdb9722a2ba4950f5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
