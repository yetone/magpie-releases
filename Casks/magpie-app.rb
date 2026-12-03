cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5519"
  sha256 arm:   "c065b8a76930be7c4cd8badae2f026cda1e22e16906d98442ae763778b7adf44",
         intel: "7c2916e7aca264c91aeb0550cdbc9ae973b4cbc4732230600f64b79f36345c83"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
