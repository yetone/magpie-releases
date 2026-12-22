cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7061"
  sha256 arm:   "4e43c965e23b6f8cd12fb9f895e8be9132e7a86ad3e8c226d2d38750d2ec2302",
         intel: "2a83bd1417b91983a6da888f196072b9a891c54b2d8be25fbe11a627e0fcdb35"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
