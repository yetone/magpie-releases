cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7715"
  sha256 arm:   "9ccda93ccced6d43e85636286578a7708b001f43ce143c8909e31d68ce0dedeb",
         intel: "b017886214b732244a11ac9cce6a008e81bb7c6eba33b1df44fddde7acb2732b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
