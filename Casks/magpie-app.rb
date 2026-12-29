cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8030"
  sha256 arm:   "16e8934f5d69801be81ec3c18a32d70aff5867c0db18f7eb5a272eb30582f9ac",
         intel: "62f45872e16d42ca5935e594b3160e1d1f3516219c3a09073f72f06ff17dceff"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
