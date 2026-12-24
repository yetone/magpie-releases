cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7454"
  sha256 arm:   "f9be4392cabc16e8d07664aeb1faa6ac1b0666bf72b73df6780bff7b49090b1c",
         intel: "2c71ed077a53d91f54a4090c50b286e3afe54420bd1f879a113f95f39114b12b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
