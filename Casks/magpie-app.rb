cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6874"
  sha256 arm:   "43fb1255142e030beb74fc6e707ca23b048c2a1867da6b0d5410923d2bc07e8c",
         intel: "427f71e4d6c0e43ad27af298657738119915cdd5099e83cbb3871c0ce2dbb6a1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
