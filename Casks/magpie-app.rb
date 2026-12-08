cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5942"
  sha256 arm:   "5ed07b0b2e11bc259d8a652be1f8cf26a2443c311879c6ab6f11b41f8404abe4",
         intel: "351ec88a99b3ded423354b2e686875203edbae17bdd5d3334020dbbc1f12dc5b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
