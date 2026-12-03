cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5512"
  sha256 arm:   "2e16622f751d22ec0befd70f3ccd94ad295830c63f92cdfda65d1a09dc621fd8",
         intel: "ac243922293609ef0ad5035caa887aa2d2c373df25305d3cbff57f9072888adb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
