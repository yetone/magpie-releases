cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5895"
  sha256 arm:   "c78fedfdec9869146877942a306c23b27bd1210ee45c26674d0ac16acb5a6435",
         intel: "2b12933bdae3ad162c6b24857d9cb54c5081b4bd9d7f45f382c614941bd26a9e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
