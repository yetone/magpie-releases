cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5308"
  sha256 arm:   "acf4856b246d25db826be6e37a280f477404487dfdea0fb0a8012e219e42fd93",
         intel: "92f1a6ab7d980038af9f98d1220bb525b7952b56e54bb8855b74e32cf6031f00"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
