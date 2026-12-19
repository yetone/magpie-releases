cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6785"
  sha256 arm:   "12177679de55dd97345f23ef4529d5e32768315c2f1cc796f4a9f36d6eb788d3",
         intel: "848859189ea92a068af0319c7e99f627135dc0b9cf0b0d1e3b9f1f99076a5222"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
