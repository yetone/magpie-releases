cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5508"
  sha256 arm:   "aab3a9cf6b6864f0956ea2ebe547968a512a5e77b4d503396e1dee101a68995e",
         intel: "5a052e2142d2d3231046955fbcf59b47ad349ff2e097f74442d9cf5c44377e05"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
