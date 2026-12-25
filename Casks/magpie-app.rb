cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7597"
  sha256 arm:   "c5333f4a4cf5cfd7b4c12f10edab66f7491aacfd82d6e488cfacf3641d3cdf8a",
         intel: "4ecc20e376194184c85bfdd24c8024b1f1b5593a5f782379cf9e2b4b0b7c3932"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
