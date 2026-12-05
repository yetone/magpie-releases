cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5738"
  sha256 arm:   "de491604674597c6317a6a447a5d20082b584d1dc0979779ab6548a71d79ca26",
         intel: "f0205d3902dcd32c1820bc772243a7ec0481b35e407c4ce9feba79cd0a37e6f8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
