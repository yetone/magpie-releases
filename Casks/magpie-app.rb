cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6657"
  sha256 arm:   "07162c7a158cf169e4d9eb42b3fdfc21b59ba77b6a0d4868dfa2895783171444",
         intel: "ec5f72a988a65c941e483f9b2521bd4e5b60fd1004e0ecd81df1fed4ad906b0f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
