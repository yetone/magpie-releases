cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5226"
  sha256 arm:   "c7a2a5c0c275692f340901366f788b39faf97ced8aca285c65df4208d34a6abb",
         intel: "51ff6f52f9456909cc4197d0084377c1344fc928eef11d6ef5657213c1e4f9fb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
