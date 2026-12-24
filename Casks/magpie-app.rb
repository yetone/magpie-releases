cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7509"
  sha256 arm:   "2f1f7c5b860045bc564261bb5bf9edee95ac1dd6dffd58722bfd4f7fa72fce18",
         intel: "cb7704db2c75ac7b7861dd3681ac1e28748a8fbdb8e034d1dac1311226da6bff"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
