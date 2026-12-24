cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7542"
  sha256 arm:   "ff257c5038e141993e752f6c2eda1979bfd7c32ae70d46d825ad4911bffff53e",
         intel: "f7abc6fce282bea62459432fa57103ab9a29960372c2bd266fe92f7f49a430c3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
