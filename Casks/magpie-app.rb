cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7538"
  sha256 arm:   "99926751db6cb313f545efc28cf6dade496d7b93a84565ba5b577dc01fbb59d8",
         intel: "d3eb279994c8a87acb7e66c712af7ff8e1cced8d86a97125edb132adc384d5b3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
