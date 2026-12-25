class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7675/magpie-cli-darwin-arm64"
      sha256 "9222a27e152ed941c38c4df835831b033bc920c4fbc425a82ee52efd13d75c0b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7675/magpie-cli-darwin-amd64"
      sha256 "ae05c03ce75cef71b506dae6c05d03f4285720a0bd53a4e1f093a5046d9c1643"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7675/magpie-cli-linux-arm64"
      sha256 "8cc753591df4cae58d5f92e32a3151edef7094c4fdf70822de1848e6b56182ad"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7675/magpie-cli-linux-amd64"
      sha256 "42bdad1270f696cb74485f5882fc9d058892df45698373736999056183f65090"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
