cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6593"
  sha256 arm:   "6c9b168bbdf579a4aa1173cdc800a465eeb2b62c960c364bdf68c7ddd798e43b",
         intel: "b857b053f7f50b3bc79624930fe0c2b9541572bbd811dd12dc52bb22d880a3d3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
