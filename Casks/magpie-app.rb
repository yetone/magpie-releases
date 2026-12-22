cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7050"
  sha256 arm:   "5f1c2f90c3b80f00d26b1f32379fa7609b1c08feb92502cbf32194932eea798b",
         intel: "eb805d5d21396b82c24f3aa3880a46fc2e1579c80f9ae5fdc64c1751171b918e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
