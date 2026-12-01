cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5259"
  sha256 arm:   "4e79445a7e3e1547ec113334e9348b1e2f716436243bd67d5e2101c38ae2ec45",
         intel: "cbbd81e5bb8596189a13af1671546fb264c875e7e7888e9ab1ea46201d01e422"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
