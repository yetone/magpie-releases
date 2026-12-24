cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7516"
  sha256 arm:   "dc3a0f1f26d35f34102c2e9ac3959b73eee28235a28c80a36c9b40bab7ae4989",
         intel: "bd450a889bb0dcafafd84aff9ee4bd611cf429d516937572d27d020f4a09b5ca"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
