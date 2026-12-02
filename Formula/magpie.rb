class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5445/magpie-cli-darwin-arm64"
      sha256 "35804788c62ae40fb915758157b2cf01530c862c9fcf0c6e2364311502961874"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5445/magpie-cli-darwin-amd64"
      sha256 "8cc369f60b7b15bcdf8fde335d54c5d5c8c4e42e72e57fe516cfb9b89243ce15"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5445/magpie-cli-linux-arm64"
      sha256 "88652558fa71692d77021531f39c5ae1f8f1b5ca3875aa02f379980625cbad09"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5445/magpie-cli-linux-amd64"
      sha256 "d4d7ef7d421dc11ff3ea8b87ad44543da58bde6f140c1d4ccd366d5bbdfc4281"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
