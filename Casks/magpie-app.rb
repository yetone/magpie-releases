cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6319"
  sha256 arm:   "460f121a0afe776225a59698347c86d3e3e1ac020970b3f0e49aafe4c5ecc4e5",
         intel: "b7933cad9decaf0f37911948cdf5cc6ed21202b73dcabfef67c63aa1dc6a3d5d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
