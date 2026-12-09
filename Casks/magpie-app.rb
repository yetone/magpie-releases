cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6055"
  sha256 arm:   "e20550e94d25f47d90e9d830f2cc50b9ca85eaeff069ffe4d70c1435545d6c27",
         intel: "bdfcdc14f17ac1922c2fb44ae93fd7d2e2d2352ed3cc238d74e23896e9725146"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
