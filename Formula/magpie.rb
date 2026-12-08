class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5978/magpie-cli-darwin-arm64"
      sha256 "00deca45f024fcce6de7c6cc216aa69fb5549e1899a21f0cd02900e505d2d8e3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5978/magpie-cli-darwin-amd64"
      sha256 "c8c894b501e2b9cbc86ea981e65c7a8213ec4c316d53d8bfc0665c56ecb18e6e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5978/magpie-cli-linux-arm64"
      sha256 "da3b2f86abe2f557eaf88e6b9aceb63a46f11742025d7fdd47ff165f89c736b3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5978/magpie-cli-linux-amd64"
      sha256 "6f0d62fd89072a0da581f34f13d42c381fc646c80b36906aa3d6fe4996f0c1df"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
