class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5459/magpie-cli-darwin-arm64"
      sha256 "18eb5377cdbf733bcca2d333628e9e94c404c8c49120058cc37c0ae8ab2148a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5459/magpie-cli-darwin-amd64"
      sha256 "f423692d53069427ce2ce2c2d1967217c2999003d05ce88a3c22fa2c228ec4a5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5459/magpie-cli-linux-arm64"
      sha256 "b020a3d2952304c868df68e545dfb96537e0642c3b80d65cffce33b09d69bb89"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5459/magpie-cli-linux-amd64"
      sha256 "d1b72f817e489b6cc80f6244d818a76aadcca15a63dfc57b1710086f25ec47e4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
