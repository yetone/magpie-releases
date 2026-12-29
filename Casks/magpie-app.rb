cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7948"
  sha256 arm:   "56a44a2a85cfc5f13e97c3f91207dd54bf72fcbd3c4c3671a62d1bc0341373ec",
         intel: "aaff51f14947e547fffe57591e1a1ae4afeb04a31f8411ed64abaedd3508af78"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
