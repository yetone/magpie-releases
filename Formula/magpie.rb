class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5253/magpie-cli-darwin-arm64"
      sha256 "fe4818982f1445b44b23d115a2169855658c1a01021bcc419cdfcc0298064520"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5253/magpie-cli-darwin-amd64"
      sha256 "dccf8b35651ecbb7998d977a107c149f9ef05f677b930ae8aecc6b4cc33c3584"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5253/magpie-cli-linux-arm64"
      sha256 "143dddb39ec85b2a371170ccaa91be66025e837137d55da56275077e7a2fc016"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5253/magpie-cli-linux-amd64"
      sha256 "4ad771dc92385d08e890171c1153d0b7bc03824592a125085a0fb9d5f92fca20"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
