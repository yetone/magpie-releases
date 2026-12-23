class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7155/magpie-cli-darwin-arm64"
      sha256 "86a44c8f7524446fdb80642cdeeb8a2628154df44d1d3ea14640052ad6527f4d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7155/magpie-cli-darwin-amd64"
      sha256 "4b1cd1ffa434db7127c30c2d2b0491a1571b49196ad3bfbd9078870fb8615867"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7155/magpie-cli-linux-arm64"
      sha256 "7a519302594d92e72aedada41b3912985ba4eb4a0480ed6fe58c8f5c30ef6bf5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7155/magpie-cli-linux-amd64"
      sha256 "811efe4d57910852fd15995f4ce0ddabc268154627cdb709e3d34f971ce41f35"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
