cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8024"
  sha256 arm:   "d8123cb878286763bbdd4bc77461d7087725c3ca17674a408c39dbcc8efd8bad",
         intel: "4106f5c1b5264647a384656b8933041df914e3cebf5b69627bf19ac8558e77c7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
