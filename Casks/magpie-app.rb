cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7323"
  sha256 arm:   "c3121e2451c9775532121e5a19d4a91c1e32f59f2d7bdabc44039f70110a4ed6",
         intel: "b8b90e74a41629b56a0b5b9836173b523312b1d4eac4c7160d006ff0715809ba"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
