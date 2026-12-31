cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8132"
  sha256 arm:   "dcf806e6856d57d2d2b3f37672082ba9eff3ebc9d97ead0a766b745e0fb60f84",
         intel: "9a7a8b5d337ac191c0fb98ad07b70ceac416bbd31172947353b0084fdc235bb0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
