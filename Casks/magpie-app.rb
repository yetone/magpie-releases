cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6248"
  sha256 arm:   "4282affb8d4e709f8d9beac609942832a45474df76f5738282abcef841c25843",
         intel: "bbe24a2059e3fa66b4baae89f31a0067acd3d9dc6451e8ced1051760923cc501"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
