class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7770/magpie-cli-darwin-arm64"
      sha256 "93d2d2a7b6a395206cb709857fd4f8e6300fab7243205fa6d99bfa9e11d190ba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7770/magpie-cli-darwin-amd64"
      sha256 "86da8c290723f85f027327b2a33f012d6fafc008429b8fa9f6726dc429fcd29d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7770/magpie-cli-linux-arm64"
      sha256 "d59774a3861df12818e760d8cf3e7b82e2c0355a8895b4215c471c3dd6e5467c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7770/magpie-cli-linux-amd64"
      sha256 "8ac5e18019bd8e0ecceea3407ed8dced4693f0da670e52f9983b53c644ebf3ce"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
