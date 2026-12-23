cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7204"
  sha256 arm:   "5f32e67f9444312ec421554d3bff74f3beb9fea059dbcfa930942e59d0752865",
         intel: "1cf0d6b37070beb2775524dee576bc57c385b09f9329058c9253b3abfed96946"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
