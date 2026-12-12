cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6300"
  sha256 arm:   "fb026a0d69137d85df4799fa0156f860d877b598f44bf5e56a431b3efc13c9ed",
         intel: "fd2c605056be093522faa9c72c45822ea09a6a2d32556e7da7ec4834a4d9497d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
