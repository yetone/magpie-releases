cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7596"
  sha256 arm:   "f959e36ae7ea51ecafb2fbef2b7344e61b141f01e47f29577026fc9e65015909",
         intel: "2bbb2e64998caa568344250ff7eebda7ae19b33b58dda8430122a1b9e75b4281"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
