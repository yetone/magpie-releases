cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6604"
  sha256 arm:   "cfc4f0c9172888efdb8e565c985148a7cf63fbad09a5cf0d725961487d07110f",
         intel: "40807f7e569b7d0e96e1315474287abf1e3ceafd4eb9a4082b28bbe3c0efcec4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
