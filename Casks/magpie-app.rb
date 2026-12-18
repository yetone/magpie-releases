cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6675"
  sha256 arm:   "0f62a1dfb8178178c1fb016034bfebe67d46f0a271a07b3a5b7cf888c8af476c",
         intel: "19ccd73806fc4e2d0e2e126ba5b257aa647c1084a0ead713c3f13a6d12f3d68e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
