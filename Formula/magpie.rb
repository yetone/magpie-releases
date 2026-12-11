class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6254/magpie-cli-darwin-arm64"
      sha256 "6a14fb790b18285262a656ba89831cee608082b45e92c8bc0b27c6c57393d03e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6254/magpie-cli-darwin-amd64"
      sha256 "df2dfd751ce5b175c12294033f3b644d96ed298a79a97ba21ae485df1ff38eb8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6254/magpie-cli-linux-arm64"
      sha256 "d303c37b620d5380099407d633054bedccdb68ccc56ab7656acc8928a344b7be"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6254/magpie-cli-linux-amd64"
      sha256 "ed788bc7f175a62f2b90650c20c33199f78d3202b89fd2ad60d06d0bb23ceba5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
