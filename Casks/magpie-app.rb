cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7754"
  sha256 arm:   "7f241eb7cbc90dd1e775beaba2c68e27d3cc102be7e67bbf7773b0f12aabd87a",
         intel: "f3c5a2f14bcd244e2c9ba4645cf980f2302666bf2aeeeb87152c41cc997de4b3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
