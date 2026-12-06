cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5791"
  sha256 arm:   "c007158cc81b00f59282c928f2076c66264bc0f454744ccd2fddb8582a0c479b",
         intel: "06063a8a3b6d26fb64e52791a711a05e62888ed051c25934672cf5155ab1e891"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
