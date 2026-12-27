cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7854"
  sha256 arm:   "3fb4dddb65147fd153b7162b4873a6dd91cb48a225231e087a0cdf07fdec5f6d",
         intel: "2ec20ed51192841889836b5df5068f3c4719420f5e09d3914105e0a6273e751d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
