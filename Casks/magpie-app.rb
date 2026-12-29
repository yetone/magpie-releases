cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7994"
  sha256 arm:   "da586ab6e091b6af98932f740cca1e0d2c906c4211dfcca3ac70b4032924f17d",
         intel: "a6c246142f30f8c16ea14224cf5f68800cca833275d23bff52699e2cca802d08"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
