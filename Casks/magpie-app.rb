cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6307"
  sha256 arm:   "8984cbde05b3938815a6fdfa70133b17ed638b4d346259e1691a21753ec69b7e",
         intel: "9ee55295b5153089cea6fcc06e5aeb69a435167a9032ec777782b4986398794d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
