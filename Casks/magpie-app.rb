cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7868"
  sha256 arm:   "2af0b8065a3e772ef92909785b6a46e1bf9da1699a029b7061a200f3acf2b779",
         intel: "233f0aaa76fe19bb64a2c66a160cc1e2df745fe4a54f65f8d46bb8c11c8cb688"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
