cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6247"
  sha256 arm:   "23e2cae033b1977cf53abd2895b6eb14b790345351fc42da5bb2c1e70c89599c",
         intel: "4967b23ab1d9014403753d0bfaa5f277db7a68d9091899311a8fb1f740e09a44"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
