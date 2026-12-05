cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5771"
  sha256 arm:   "c626db0abea895b5e52644431a60239cbb267168034518808e39dc75af020d0a",
         intel: "a685dfda915260cbbe94282f9ab27195c3547884b1746663b79a4e06bf20bcf6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
