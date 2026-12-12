cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6332"
  sha256 arm:   "b75bc66b0acc36d2a732e7b0aba2d01c040207db45fb81749fc1ff55dd4730b4",
         intel: "131fef081e83c01bcf2249a04f92b742d6949198584decfab1a232d75293dc94"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
