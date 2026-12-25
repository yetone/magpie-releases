cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7673"
  sha256 arm:   "bd7707dd8ec50d64973f2ce38c455f5784ba1d76e1d1bc8a4e44c08c40620a7a",
         intel: "4f823310a806571cf29da0f75b92e5e35746ef8dc97c5912a87fc57f928fb279"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
