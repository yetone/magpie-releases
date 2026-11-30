cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5224"
  sha256 arm:   "597a7cab4068f3d54154be382da7d53d8b30cfaccbe0e35dc4f75c132fc35e38",
         intel: "0fb34bcae19ce24f78b6e9dc95eaf1bc39d6e6e34f9d822b349115885f757509"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
