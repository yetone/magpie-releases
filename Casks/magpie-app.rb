cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6843"
  sha256 arm:   "b8836f9d141baed3e012cd1026772e0a85c0771d4bfb1619c4d959bcd0200331",
         intel: "3602f2269b7a24b36bfacbe32c57040f691785b65f2d770ba5afb030c74b44bb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
