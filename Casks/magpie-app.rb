cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6360"
  sha256 arm:   "fc52568053b9050b927283c1c6e055047070be5ab4894362a8716ac8fd1c3c18",
         intel: "d11c8b0c0dcc8770743829b02d9f69974fa333a0d2001531209a4edf0c048aa1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
