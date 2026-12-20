cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6896"
  sha256 arm:   "008183717a0ac215a42c5e94737ab289bd0b942ff73f9902c0c545dca6505619",
         intel: "44ebb8ef4613fa3402635f66de2fdb8b79d1105a15293305aad72e254712d38a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
