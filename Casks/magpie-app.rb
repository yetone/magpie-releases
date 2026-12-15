cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6591"
  sha256 arm:   "ef730033afb76ea2ff3a9025756a23406332adce0c4a9aaf8c3b5dab27422a4f",
         intel: "1b6814ab1e0e843c1221910f26f1ff12c9e356112d811f4c8d7f01484a95fee1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
