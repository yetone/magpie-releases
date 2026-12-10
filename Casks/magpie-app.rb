cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6148"
  sha256 arm:   "b3c5fd323a378de55046606f69cd81803bc326ed0f0b6a456fc719eb45c06437",
         intel: "9531e0dc632f31157239de064f90094779d744e1fed97bf17b5ce3880fbff4e8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
