cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5515"
  sha256 arm:   "d02c5a61d15e1032bcd3f0a747490810317b05f634d55ff157d23e7f06385976",
         intel: "90b3dc453728a4f86dae8b52f35289a659d79270f5e25cc9c09642fd63e42e5f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
