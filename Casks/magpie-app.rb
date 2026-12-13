cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6350"
  sha256 arm:   "3a2075f558da275005f8f442ab7e6022fd70c959054b2e1327e3b6663182d8e5",
         intel: "2fb6359bd861f1f2990ab264d7d61d27d3841aa07448c957c9bafdbc12a7a02c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
