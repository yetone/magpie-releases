cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7240"
  sha256 arm:   "3d55b951e3b3fb7abd4f4bec5080a9038056964da14dab5b0d3e2bc6b73aeab3",
         intel: "2d9ef192e8a6c8eb2a7cb8a387bd0368c826657fd85c27c47f64856a8332d3ca"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
