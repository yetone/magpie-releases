cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6961"
  sha256 arm:   "8094924d5708a3742b9430158ce836eef7a98d75c9aecaef987582b59a0123ea",
         intel: "27c52762dd30f20df358eeeeb926e265240cb1a5850fa315cfe5e847ef1c6385"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
