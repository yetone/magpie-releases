cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5969"
  sha256 arm:   "baecd05670dcdf073bd807598cdc5d4094de049c42f71c8d823738665eaf1103",
         intel: "ab505e02a7ac80ab9abe0963ffdbe477c24697222631b9ff0c598ce3c43628f9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
