cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7382"
  sha256 arm:   "c411b7f123733fdc6a4d8b502ddc5f6c757f9f8a3c839be88d3b1d9ac06326ed",
         intel: "f342c31e6076bbb3d9d9dd70e4d68c231bc4e4ff849daa884d9e309fe1110ca2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
