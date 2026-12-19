cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6846"
  sha256 arm:   "8eda65cda876068e1f01c52999c71767d05d008118ba61dd4883f03b947b8ce4",
         intel: "fa47980ce5e26c885307b793ac1cb4287982c89866ba3dde304a9dc548ed4a08"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
