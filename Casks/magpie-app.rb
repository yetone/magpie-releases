cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6129"
  sha256 arm:   "b6986eb1dd337dd2bed83cb8c522d5f201d87da2ba28ea212afbc0521323559b",
         intel: "876d5c945788c9df6290c170866cb0c8b9f97461823c5207f4b2423c7ebe3a5e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
