cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6804"
  sha256 arm:   "ffe59e80aacb26aadfa8c1b7c7c9d064464d25681567f9e2d8846804aff89898",
         intel: "fa9398cf4f1d2983fcb2cfed8ab659b976071c50e5f449c89bba6ded89337a16"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
