class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5526/magpie-cli-darwin-arm64"
      sha256 "c102c76df3e8dc981305066021dcd62e31aa568e0d2b4df6afdd794e49a9fe4d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5526/magpie-cli-darwin-amd64"
      sha256 "a76ffd5dfeea1f6e60f33dcc8483ee6e771ed8ae56e348905c54c37e83edc8af"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5526/magpie-cli-linux-arm64"
      sha256 "056321f0137506a0c48c514626cb38f626c016e1e716bff95ca519457b7b6666"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5526/magpie-cli-linux-amd64"
      sha256 "f7c6872fbc7c77390d629911b42549e5d8f25ca4756773f9d069ac96f2ee655b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
