class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6263/magpie-cli-darwin-arm64"
      sha256 "8993ea9af418d3f668d99ab405fb266c5fcc74083e35d073517b282b2b419861"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6263/magpie-cli-darwin-amd64"
      sha256 "17747234545ed6d52ef8b493c9e25dd686edfe1f7c47f6ffc9dd1f65866ce7d9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6263/magpie-cli-linux-arm64"
      sha256 "3f919cb23ec749b923ddef04edf5ab386350032033fd9a9cdfffdd23ac6ed939"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6263/magpie-cli-linux-amd64"
      sha256 "9ea64fca37839e0094c151ac055b020c69669aab5a1791461fcdef3957f345eb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
