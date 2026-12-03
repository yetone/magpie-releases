class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5520/magpie-cli-darwin-arm64"
      sha256 "656b0307a6ef1ee7c7e77f543102d26bd13b7d68f50cbf5587a3975d94d2dbe5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5520/magpie-cli-darwin-amd64"
      sha256 "7aa4e0f48a617005e9746f1ddab4367a15e1b59abf4e7cfec0278b23682eebf4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5520/magpie-cli-linux-arm64"
      sha256 "6a1c75189722da3a97ff5b7492e060ade721cff3f1cf8921a84adeb466e1cbd9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5520/magpie-cli-linux-amd64"
      sha256 "43237d0f3ad094e341e889f43b1354c526af5ebc0e65c21a50b94372418beafe"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
