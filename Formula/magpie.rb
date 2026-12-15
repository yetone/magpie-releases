class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6596/magpie-cli-darwin-arm64"
      sha256 "9998a287e126e89cd6886ba9639317bf63a07cd5ae45bea3148cee4069ac14fd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6596/magpie-cli-darwin-amd64"
      sha256 "19e79bb2c2e23b4692501849cdcc79a75b4165f3321957bb1bf1a140079c32f1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6596/magpie-cli-linux-arm64"
      sha256 "a0c1757d3123dfc20df28ef30331a6786c082a051b5ff545794764af5e8ea116"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6596/magpie-cli-linux-amd64"
      sha256 "9de7c9d57294dc12c8c52212f2ab3520ab2d3e0622563ac072e92b670b6b71cd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
