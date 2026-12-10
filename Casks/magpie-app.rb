cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6096"
  sha256 arm:   "113f3e58284440be7efc89a17c4a6087f6383b37fe0dde53c0375221fed3e28a",
         intel: "dad29baaad1de61d8d9fee08fcce9c98241f1805752091a93f54d3ec0de9fc82"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
