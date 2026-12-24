class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7338/magpie-cli-darwin-arm64"
      sha256 "80a2ea388935980f0e48af4f695562229bd0fc40993c309985b9543a3ce3d99a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7338/magpie-cli-darwin-amd64"
      sha256 "55c36fd83a8bf07d1fb8c4e5eb59355eca33e5bef6beeb18f4a887ab5fae961f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7338/magpie-cli-linux-arm64"
      sha256 "de5ff3278f62ee4deb8e8a65b99b287b752f8a38f0bb21501b73528b7a343be7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7338/magpie-cli-linux-amd64"
      sha256 "4fb39a140ee5112aefe4d6ec560db30bd8a6d0ab49064ce03d3d71768387302b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
