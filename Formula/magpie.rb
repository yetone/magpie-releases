class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7656/magpie-cli-darwin-arm64"
      sha256 "f89bb8be120aef5131f26c06066e3a7d519c22f6f0a3d23b9ebaf2290141e18a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7656/magpie-cli-darwin-amd64"
      sha256 "b3cf4aa396b508cded144fc784b1bfe7055d9f888f08c23cf91c1aa121faa039"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7656/magpie-cli-linux-arm64"
      sha256 "d1934cb52c6d9d67494f37979bb75e8a0e490e1d46f90c71c7bad0331cab5f4f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7656/magpie-cli-linux-amd64"
      sha256 "707401363b7a6c4a08bfe764dcb6e742955c4a1a498c0eb415c7883af49eb614"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
