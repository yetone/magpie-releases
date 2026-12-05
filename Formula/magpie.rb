class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5731/magpie-cli-darwin-arm64"
      sha256 "d19acc43e6715e2851da656f3560e612ed7044b0b4b722b11ab595aeb84cd760"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5731/magpie-cli-darwin-amd64"
      sha256 "92428779713fa8f29c6ae6f2ef5a927410a2c4a229beaf60ad678461451867ce"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5731/magpie-cli-linux-arm64"
      sha256 "1d40f208a67986f153d5326dbb8a49d97e7ce8882b0223a830acd3664baa973a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5731/magpie-cli-linux-amd64"
      sha256 "1d8c60a0c092db1eff4d4c7b31f9f600b3262787108a81f1091121b5d3645aa3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
