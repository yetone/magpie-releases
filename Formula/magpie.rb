class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6644/magpie-cli-darwin-arm64"
      sha256 "33d556d9775bef32a19f988086310526d2837fd2639672deeda69874c1b5341e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6644/magpie-cli-darwin-amd64"
      sha256 "e49b50272cd06dddbc468f38cc2d44643cd2892822e3b8c1547ee30e3d9b53dd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6644/magpie-cli-linux-arm64"
      sha256 "7eeadf3794630134677c009efd56f9c38f0d6ad26fee738b922c34d54a09c330"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6644/magpie-cli-linux-amd64"
      sha256 "932c04a80b0b513f10f70854ebc916e351fb79aa89305d09b166ba57d6920802"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
