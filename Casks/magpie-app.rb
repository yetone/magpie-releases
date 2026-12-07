cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5861"
  sha256 arm:   "afbb27bc6bfdd98c7a366a00995e004ccfc4a420d94fcbd6b68eb56648984dfa",
         intel: "aad67258fd6578676179925d188c0fad29950cf1fe5f30c656b989608af102cc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
