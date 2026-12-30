cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8093"
  sha256 arm:   "832a609828f9ffec7ab330d9c7d5b5b36dee0c508e6521ed632feb80ae5ace0c",
         intel: "a2dddded39a07dc8ab5ec57a35588ffaa9ec304a7db754a78c5ace04f9429f30"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
