class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7313/magpie-cli-darwin-arm64"
      sha256 "e7b9ab609a0e53c00449eb254a3ba9eed06ab784f407ed7f8e559631833c3495"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7313/magpie-cli-darwin-amd64"
      sha256 "cf15b3591a089a53450b6774b52a552877e21aaac539c650d836fa86ae0a0655"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7313/magpie-cli-linux-arm64"
      sha256 "dcf59692ccc6b47e28c9092dcc2bb19c21c8d7ab2f51de6b394595ed157ba677"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7313/magpie-cli-linux-amd64"
      sha256 "785307a33c864770e850c2bbb7b63fe9e70312dbeb141b3220b2dbab23c920b8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
