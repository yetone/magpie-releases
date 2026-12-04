cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5683"
  sha256 arm:   "204688bbed21253a3cf7063fa1c56c9909afdefa0546aa376a85a59266d8645c",
         intel: "b6eec0e5d84ac414971de44d72bfc0ea05341cb8bfd34360796db95c7d203064"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
