cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8068"
  sha256 arm:   "3d814a80051c27afb334f55c059ec8e5b98fa338861980bd345fc486e4b10ab7",
         intel: "d99f3ea046179d0e8787f3bb1116f105405b6aa50fd155b3dbc38e0dccd0860c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
