cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5702"
  sha256 arm:   "582536215ba443b6ecc51bde2476f8173088624969812035ff30eefd635434f4",
         intel: "fe0f099af0d40b884cc12470b6853c19847694329e7ba44fa051847651ff5e8a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
