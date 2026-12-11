cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6181"
  sha256 arm:   "d062af0ddb7e75345545c6e075e3a6e5491c82b2dc44c4cb8d28e5ce44edde1b",
         intel: "1f62eaba38745a8894e14c820c651840c2d1e294d0bcf4c3dc05420a10ebfd3f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
