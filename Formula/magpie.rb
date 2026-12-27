class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7878/magpie-cli-darwin-arm64"
      sha256 "40bb89b873a778b523d07e3c9e89252596c85d850baa9d9fbd73a48a978ad530"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7878/magpie-cli-darwin-amd64"
      sha256 "89c5b1e66152cb27cc7789a7623785c0e7bfd48d89fd034e769044a5ee4e2858"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7878/magpie-cli-linux-arm64"
      sha256 "085a05f0721c64cec530f0862bc06317026c5e0fb17a5d285922a1828864816e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7878/magpie-cli-linux-amd64"
      sha256 "5dd813bcbcf75ab4fcaa9bfee925b1e34b50057a99a262b4790a2a3ff79e8ee5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
