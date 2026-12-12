cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6303"
  sha256 arm:   "1ec462861fc8e1974c09b591ff8eef6f2c03590949717b0275415054df2ca453",
         intel: "31438071c85323187ca94475538354930853f8671b9ae8ee57bf9af365de9c42"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
