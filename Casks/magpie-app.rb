cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7995"
  sha256 arm:   "3f31ad4576107e03610013c2a75909e0eff709ed17e7556c0fd6f934b3659faa",
         intel: "991b39fe88b05d591d1aeb27dc7eec3804110b2bf242a105cb3a59980a63315a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
