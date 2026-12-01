cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5246"
  sha256 arm:   "9a4d989d92cd9a31ef19f974f2b20402a7a19e0b9523d836cd0fc7b659eaabff",
         intel: "acd044aae9ce153da3abaa92066306ef12aad7efa9c128d4aa66fb910c3ad43f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
