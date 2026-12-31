cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8173"
  sha256 arm:   "d683aae970a515f60e4854d21a17bf24e5df7251a69f6406a4b12cf0eb352778",
         intel: "837a474c03166c9be4523134e23532abf829cf3149cc1f9cc13bd3feeaa3cdee"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
