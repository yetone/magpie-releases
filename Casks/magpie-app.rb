cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5743"
  sha256 arm:   "936d584ad01f5a151b7a434ee488c8a7d9ebcc34633c9be7e8c3715baf916812",
         intel: "9d04354d99af3604d0ca6cab03abb4a2d599d7c97a4a36981dfef60c5942626c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
