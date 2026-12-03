cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5489"
  sha256 arm:   "414eb024013967051e5fb5be840fd08557b5b62c3d89b9a90106d5f64b31d671",
         intel: "21091ef565edc9944129bd8b93263be41a1736bee4e51d7b9a3002b8a073379e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
