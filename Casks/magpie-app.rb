cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5499"
  sha256 arm:   "15ee480ee53a6d76c3c4131a4d66ee4e5117cdfa109ab7c2d505f0b91142ffca",
         intel: "77af1b818a7e7084ddb66b77a146a7efb8c7c0df1988d1e923fc8abbf2163dcc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
