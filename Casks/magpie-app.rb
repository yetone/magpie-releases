cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5548"
  sha256 arm:   "fa517ddbd46a8d2db38577082b65e1543e18431068b1313d289a0fd171bbb13c",
         intel: "1aac62717d2f494bf8666e83b15d996cc3a768ca510d9ea0e0794a463e203f25"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
