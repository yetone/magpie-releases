class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8048/magpie-cli-darwin-arm64"
      sha256 "850c234a4d3ad670550def5476b82a42dfc000a277c664e9f78a12ce527d19ad"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8048/magpie-cli-darwin-amd64"
      sha256 "196056aa31261b0e79fa5d1aada2454b5ecd55eab0bbe759c052ca4a5805c46f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8048/magpie-cli-linux-arm64"
      sha256 "8827e2a172e4d467c15d48133fc33627643e4aed733a9dd08492999c9d86fae6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8048/magpie-cli-linux-amd64"
      sha256 "e44eed1e1ef1ced95d3baa8fcefec9b5a2d223f07ed4afb18463d5e990ae9112"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
