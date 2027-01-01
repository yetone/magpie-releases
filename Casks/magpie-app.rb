cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8215"
  sha256 arm:   "f1b36c2f17bc1598659f062ce4999b5dfc1d786f42f2970960bad893b50e6a4f",
         intel: "f653fffc7e46eba6f28a209d5570adfb24ca1b0286f57b52e0475edd1ebf01e4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
