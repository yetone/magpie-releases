cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6364"
  sha256 arm:   "caca220926f1c444452365cf7f2be40fd9d2982aacf83f59e967ae22c3dbcd5b",
         intel: "197f8e9f4ea696041223a3e65c213aade6c28e2fa13f7dd30ba60db0e6b3460c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
