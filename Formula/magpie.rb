class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7009/magpie-cli-darwin-arm64"
      sha256 "d3aa91db7fbdd81a817592dd2326f4a6e4e3a9d1c4329c5b507395ba31fcc92e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7009/magpie-cli-darwin-amd64"
      sha256 "efd5bf56bf7f33c906f4660fd646746ff1ccd588ba5740dad9ccbc6b051ac3c4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7009/magpie-cli-linux-arm64"
      sha256 "dc025250c667e8f1c595ae0af644a0d2187a6cd673d01218f3b2e02406546cbd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7009/magpie-cli-linux-amd64"
      sha256 "77a739362a879cad1cc95e2ef84be3b87654b0383421e34f3efd6754afd2dbf3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
