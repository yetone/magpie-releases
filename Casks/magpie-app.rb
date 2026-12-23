cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7171"
  sha256 arm:   "46cc2c2c556890323768fc52943c6c8e07c3eed89d00efc34050559f0e0dd026",
         intel: "b92a0ebc241252cedd7232dc881faa4abdb0c2043cb010f4e8113ab1d758259a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
