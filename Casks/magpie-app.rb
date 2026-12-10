cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6149"
  sha256 arm:   "a60024c78da0972acd4fcbfc245752d73485062a7020f977a8ef29cd45cb8645",
         intel: "e1f6100d39c56860f3571c8c2db99a7c6264328650b5246ad2fcd786915d863a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
