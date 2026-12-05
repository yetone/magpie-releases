class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5709/magpie-cli-darwin-arm64"
      sha256 "838f73465b0592234b4141ce11e8795b27417455765db5cc4209a4a6db4cf20b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5709/magpie-cli-darwin-amd64"
      sha256 "951d612a4c9845fb05a3be8135625b6f98f5935b06f062bf272d8558bf2abe7a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5709/magpie-cli-linux-arm64"
      sha256 "a2d1d9d0c869a8358ec92533c869b24b8b9436cee0d5ffd7a13ad7dda9b0423c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5709/magpie-cli-linux-amd64"
      sha256 "58f302a74881b7bb30d72ec6590b88fdfe75e623c5b857da2f5642a134b3f77a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
