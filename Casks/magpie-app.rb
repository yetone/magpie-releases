cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6619"
  sha256 arm:   "4a3ebd8e8e0d8bd9e1677b0d5ea2ae993fb533b20e46160bb9e1a4c7a5cfd52f",
         intel: "2468e974600244d75ec6b597047dfdb5a1009f2a9ac34ac920e5d5d87eeb2416"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
