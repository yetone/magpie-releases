cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5112"
  sha256 arm:   "5f4f375f0b3a7158c11ca64f4a04511f56414249ddc77328242caf157c7ae157",
         intel: "15e247a144ddd86ddb573eba3add558a07e20e9f44a91117e19c62c4ffb57bd6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
