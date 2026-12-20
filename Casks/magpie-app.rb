cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6869"
  sha256 arm:   "a84443a40f43a05916470fb249f850a5840abe6548b90cf0677d15c79347993c",
         intel: "d47cb6bed13bfa5db13ae4205cf1772ec3f957d6d6ea17984833a6facfc07e92"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
