cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7760"
  sha256 arm:   "6168e3a3c532bfab4bb8c0741944bb754879bc66017fadf809375c7815aa510e",
         intel: "b176bc9475abceec1c191534051faf3fb28ce1c1996c19b0e3ef3a5472dd79f9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
