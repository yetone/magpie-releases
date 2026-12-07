cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5901"
  sha256 arm:   "56c4f77c24b6c95677a5c93bb20d99edcf49a3c39631ebe557b0e3c398cb05a3",
         intel: "fec2d160fb92d117a250215ca756d77ec5e2cd3d09552236032c17f0e5682013"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
