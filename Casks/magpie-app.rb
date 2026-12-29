cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7967"
  sha256 arm:   "9ffe7d265b370417b6d420e5427abd658d616dee8aae219241a2e8d31176150f",
         intel: "969340abf4c94fb610109f4536e9cb69cd2f390669cfd823e3cf1f4cd2cb3a82"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
