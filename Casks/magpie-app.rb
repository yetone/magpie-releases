cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7896"
  sha256 arm:   "a5a20f0d7d6b215341d1156aee89c47394d74588cbaaa9fd3e647f5e4454a3d6",
         intel: "05e818a3e34f8e7366a16032b447e8c5338962c69c1ee9f72ef2c7751c9f9413"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
