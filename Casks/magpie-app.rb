cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8105"
  sha256 arm:   "777a62b2bebee4c4be1db0c1432dc8ba09f88c343f27e2da615471d82286d37c",
         intel: "e418a9698721f6f2f89947cc58628bc1b04aa946ba74cf8686f129ceef605228"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
