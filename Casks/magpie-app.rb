cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7134"
  sha256 arm:   "96bebdd4ffa45466cae3dcc8d349790df04703377f948852c2aa2bc3fea829ff",
         intel: "0aa12a30b9ced1a3a92efa5dea8e1c4e5f7e97bc31aa6437c77c8d695268bbdb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
