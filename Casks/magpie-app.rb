cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7164"
  sha256 arm:   "5ffa76b1993b619f87f5fcee2caacb61d59c3e445514f50c95a222f4c63c1b6b",
         intel: "e0f37205c8a9fc58c270a2ce257b97a2fa4f613d5eda9c673703255d4e35f00b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
