cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6671"
  sha256 arm:   "749fe76b934951b2b2d361692f30133e3e907f2d5202a9ce06bda8c9a553974f",
         intel: "3381f38a9674b99e1ce2f1935115c9a5c94a008c899a3a81e3cd66b135dbf4f4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
