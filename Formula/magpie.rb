class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6341/magpie-cli-darwin-arm64"
      sha256 "ab618ad2e73d4aa70b59f4656ca258bb48fa36c344efebe5c7d68b746b90fc5d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6341/magpie-cli-darwin-amd64"
      sha256 "b7a55298ea47bfa961d1bc5a954e6039bf75ea3730ca0f9e55bd1dc5b38eff15"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6341/magpie-cli-linux-arm64"
      sha256 "705caa5a56c263ddd135b25f7770bb26ca7ea39a534bf642fd799812cb616fcd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6341/magpie-cli-linux-amd64"
      sha256 "c11311120937c58238e67fa7ff1663b3208c73d08e2951383b3b5479a9992270"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
