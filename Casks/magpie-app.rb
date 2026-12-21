cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7004"
  sha256 arm:   "31bd6c0aa599bf6f0cf92e15848a97fc4d5e238cde92bbbdecd4d39d001abcd1",
         intel: "3ef8159d97ab5f5639eeb9542d86b35885db292564952788a89c3e058a04393c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
