class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7943/magpie-cli-darwin-arm64"
      sha256 "11dfe63d6dfbfc4c142ca848be3423be07fa972d3d11f62fdb07aa37e6388679"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7943/magpie-cli-darwin-amd64"
      sha256 "5505f9b0e3797d08c94f7f1ae1ad5ee6a11488425d7824b34ecc4432a32ad175"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7943/magpie-cli-linux-arm64"
      sha256 "a2b493f88ac814f135c753a77fdc270311708b62d65d93eb49ab804dc5ea15b4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7943/magpie-cli-linux-amd64"
      sha256 "44a8307f70c32a08f2b41619e6aa1d80f4bca1a1da2e7f8f119ffc5068ab9d4c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
