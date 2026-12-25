cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7618"
  sha256 arm:   "a8d38e8db600f4717b1f3599f534786f2ddbb991648653724f710c60b8dac92a",
         intel: "8f7242d6a33a242d0c99346c6cb4262be94348e68b2e76945d6ddbcfc6a25881"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
