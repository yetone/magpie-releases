cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7128"
  sha256 arm:   "124b9acca5f7834aac04fbc35c32cfa702643059069a28dea65808e662aa4bde",
         intel: "45d8282c5f8572b6387e242b4ea7cacef430ba4c3ff5691cf36f230d0a0da84d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
