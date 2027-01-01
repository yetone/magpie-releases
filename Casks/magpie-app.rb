cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8196"
  sha256 arm:   "aa2b0602158bc77be1c5857ce810f2ea12b1fcc5dbc9c608637539adec05c204",
         intel: "aa703ae521f8cc10ad913c3db5890d966d197b02464da169dbdb4fe836e70af9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
