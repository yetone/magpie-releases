cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5179"
  sha256 arm:   "f8045afc14dfa50bfa25d36192d7ac19827891602aee7c77fc5408fa8acd9c46",
         intel: "e6a7eaf764daebf3a17296f34b33eaa5741543d76a69f675613ca01e2c23d3d5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
