cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8160"
  sha256 arm:   "4eba8a346121734d7535ca088ec5e2c1dba65fe655be7b0675c12d76e82432af",
         intel: "3e2decc89c2da4b9c7acf3dffcf67ed03b3fb40ee20158f541ed5b8ce64d1fd1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
