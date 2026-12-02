cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5399"
  sha256 arm:   "da8ff2382659716d171c79dfc118ff5caccef83564a695a0a732acaca1fe8952",
         intel: "6f8240d2891a3514f2245dd0c212e432b2cfde0a0fb233a02a58971828e22229"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
