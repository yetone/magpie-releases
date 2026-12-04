cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5582"
  sha256 arm:   "eff88b57719342825e717df0a3d4163aa0e0243b2f9cebac5187ffec4a15ad6e",
         intel: "80c704058bb60fb00799a0b757c26b4d239a31b0627581609c6f14d5b720bfa4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
