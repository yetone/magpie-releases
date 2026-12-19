cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6716"
  sha256 arm:   "9b03a42f6fcd10139de775ea2c308fa6643bd8ad2aea72f1b427c21b796ccdb1",
         intel: "3ec6c73f7fa2305a1969bea59c53a22845cb410e42b282dcef753266284bb81a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
