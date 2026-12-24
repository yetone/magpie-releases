class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7414/magpie-cli-darwin-arm64"
      sha256 "678fd8326dd46ae9ceae8128c1dd51451ee27e0e3f74bb38d6d2cb85a54bf8cd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7414/magpie-cli-darwin-amd64"
      sha256 "03c6d52cc1ae7963e82089af26c1eb472ef934aef73bc4fad8599a618f95ebf8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7414/magpie-cli-linux-arm64"
      sha256 "63c584ee12d5ee1887568e4a01863020fec96a3efe94dc36757209680e183c62"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7414/magpie-cli-linux-amd64"
      sha256 "7cf5de795880cd5e8a8415e5731784015b8af8e30787c5ece3b5f08bc61b5856"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
