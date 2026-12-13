cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6391"
  sha256 arm:   "d98272d10c1c63cb6108111a119e62cbce02c6c363e224785b84b280975611c7",
         intel: "9c695fa769ed6528d3d2b5207f8c324f87d5470414c8ba7035e4661461c60666"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
