cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7510"
  sha256 arm:   "a1e38a28895eab96f105fcd9bb3f6a94db8c17e7f01ac089f3ab29333f0c86da",
         intel: "4710bf483d1872bc4a14b83cd5d5c40d0e264bfea20f86125dc7523278dcff73"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
