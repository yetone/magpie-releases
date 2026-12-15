cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6571"
  sha256 arm:   "433972ea1bf9c1ff1f79124b37e510b30bb1fb73ec3cf7f5c82068b3cecb889e",
         intel: "1ecd6b114421e55d719f8d08d0e7716e1478e026787572d87594514fac7e5572"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
