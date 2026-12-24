cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7504"
  sha256 arm:   "eebd29bbb03212cfe32729eb2e197f9c9f2c69f8a12d280ddf0df1d4dca8980b",
         intel: "ef40c55ccca87a64a931242f63c28a21918c2bad98b91d53d306570974805cdf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
