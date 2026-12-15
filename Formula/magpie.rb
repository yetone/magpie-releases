class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6570/magpie-cli-darwin-arm64"
      sha256 "726da91e9e8dc3a1dc59f0fa5b4de37245c0d8bf7d918f4ba0f024e03e1afb69"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6570/magpie-cli-darwin-amd64"
      sha256 "358c9aba7ce31fa9f7c5de16f45d812f5ec60f33a1d96c498cecabc4059fdb46"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6570/magpie-cli-linux-arm64"
      sha256 "3b8ac0e6f41032034dab14be1a11b83af0057cd1ef4ec3cf188fd8c13bbfe2ae"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6570/magpie-cli-linux-amd64"
      sha256 "717aa5d22bfa0cde913f3c0953f2178ffef706c0fe4a303a98a0dde2514edb2d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
