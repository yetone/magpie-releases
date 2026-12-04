cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5676"
  sha256 arm:   "b0cbd722b9003475e92960176d3d4d2006ccceaa830df0ab2285001903708cfb",
         intel: "90f1d9d046d1c0fbc473461bfb11cc53da6ee12b0b5e691f2bf8167228cdfe70"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
