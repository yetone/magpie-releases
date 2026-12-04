cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5631"
  sha256 arm:   "0bbf988961fb7d4c618c1592cbc20d13d5ba179bd86cdadd34408215d702bcd5",
         intel: "27f135929fa0c2431ad0052ea085cb46d8d950a762311e435539eab9e695bdbb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
