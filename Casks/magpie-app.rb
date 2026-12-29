cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7985"
  sha256 arm:   "ea497fb14ea8bf46dd80b4d70d3b87080b60861bff21356fd312eea6aa1cec7a",
         intel: "801e3b53448de110aad8da19e1a7779d01bb357165b5d4928fd2b61d2e77574d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
