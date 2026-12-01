cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5306"
  sha256 arm:   "aa974ff1034b95bb89b9c9f6b4d4f32a541a1cb74c290bd19e79c2f6fcc2c7fc",
         intel: "3044b1edb894a283e14042e21ccc52b350fa319a5a13872a6386aad0027ac027"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
