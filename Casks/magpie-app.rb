cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5644"
  sha256 arm:   "2847704e9ae42a41be8eeb072ac4811b59619d2047b8523dbdaadf7f98545496",
         intel: "ecac1d0c6a1b1f5c14a03752ae542d496e34a17ca15c4f5bda4969af971c07e5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
