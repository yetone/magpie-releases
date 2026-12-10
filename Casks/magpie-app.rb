cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6064"
  sha256 arm:   "9499474d394a35459895e7b7a0f2686922f39c49fc212c98ef389e3be8b8fb73",
         intel: "9660b3fa290c86a2d04488648472d3d064397640e072460868d1dd30c7e41f99"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
