cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8224"
  sha256 arm:   "ae6508c301d381702b92efd132168d8117cc59f64d39b038c0b6d289fa066348",
         intel: "f9337730e3d42b151301f89119898f446892131d9c1017ac733baabd7a9ad555"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
