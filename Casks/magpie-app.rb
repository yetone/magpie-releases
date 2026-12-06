cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5847"
  sha256 arm:   "d513a73195e9486d57a3e9f66e69822e1cb0f74b9b41d625381c45397cda9965",
         intel: "f6bd2495349d9cea27bb597feaf752812f0006a8f0c946477d4bf071e839b1da"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
