cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8148"
  sha256 arm:   "d49e0e7e9265061b01f64ba25547ba7d9a29b895ec3e06481c1d7fca49c70e67",
         intel: "08904bd421fe9300f7558841bab5bef151c0925778b6c60043707731b8808350"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
