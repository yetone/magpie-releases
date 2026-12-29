cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8034"
  sha256 arm:   "0ee18d03c65a68797589a2b25120c005c926181663ef89c4003aed503182ad09",
         intel: "16a1e81b58dc445296342a5bb122cea1e521f654adb7679095525d3310fb52f2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
