class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6123/magpie-cli-darwin-arm64"
      sha256 "160636f8d22f869db99984a7fb8b83f59ee97bc3c506fa1faf5312b9f2d6d04a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6123/magpie-cli-darwin-amd64"
      sha256 "c9bd1f595b626685b9d01f6fecab8c3e576de21a0b7ffa2d4babd6b387bda16f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6123/magpie-cli-linux-arm64"
      sha256 "f3f6b565c6654bd19f30c34b1804d10fff745f80a097de1d46bb5b46de515081"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6123/magpie-cli-linux-amd64"
      sha256 "de091db9094938ec45320507fc39502adf24e1bede6b236ad017b255aa14a7f9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
