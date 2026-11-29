cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5088"
  sha256 arm:   "b3fef78d343e5d376d54ad11d9941fd8a0ca29050b198858a8699f1ea45def06",
         intel: "26cdd04b8183e2182a377e6a2c0bc04c71473ec368f3400fb83cab2fcc07ef68"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
