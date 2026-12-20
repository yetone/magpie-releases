cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6922"
  sha256 arm:   "58f87bec6a8cd248adfe51562e55fd48812c2b7e6d3d9430bb81c16765e8caa7",
         intel: "8fbbeef622f84e7712470f865fd602b36057325ad09e1889680d37e16ddc2ac5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
