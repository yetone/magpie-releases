cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5938"
  sha256 arm:   "43a96be2086e38d3d49f70036fc6102cd3450b5a077de3fd468f765846f02c2b",
         intel: "5e3a67a72ae08eb0c1a55df8b45d0c84f672b71722175a4d017b80253ad1d039"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
