cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5667"
  sha256 arm:   "beca8447b65c157dfa7787281c65dbb689b8267a2341f77138e24e6c1dd1dc0a",
         intel: "dbf7044bf84ccdeac517ece9b078dc58a0af4cd3ac302648d4d221281de23641"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
