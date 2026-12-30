cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8080"
  sha256 arm:   "15a4e348032c7e1910a0fc88e3653c1c30929714d61c75325b4bcce9e93d2260",
         intel: "3952bd9647a24befe3a49419fb1f00b4028bc730c448ae3eb34eed7872e8fcad"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
