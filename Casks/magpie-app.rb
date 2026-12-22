cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7112"
  sha256 arm:   "17a3aefaecc7c1c27e4e9109ab30af329ce85a8689ba67d54e8d41265f882151",
         intel: "6501a2ba6389179db64659b19c1070d781785877d214b883d5e9c0dd38fa28df"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
