cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6418"
  sha256 arm:   "1f6f2be112befb232d50f97db345d6ba849a7458c55acc2734cea91ad54d6262",
         intel: "f845fd8c246f40fca4a14a613903501f39c31a6fdf53371abfcba7b31d10f98c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
