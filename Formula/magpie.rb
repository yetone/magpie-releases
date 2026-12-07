class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5885/magpie-cli-darwin-arm64"
      sha256 "ebeb4afa9f4abad76bfa166aaefb6308d793032c5f11f8987dd4082f192db6fc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5885/magpie-cli-darwin-amd64"
      sha256 "e8bcbbb6247838a6e1d51d71539d6a1f773d6976dbd1bbd42e68a40010a74e56"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5885/magpie-cli-linux-arm64"
      sha256 "e15c3b95d28e7e8a5ad1c22273c6ef9352cd2d19be8ee8891cb2f580344a6210"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5885/magpie-cli-linux-amd64"
      sha256 "e02473383d6e1ed491528b68c0bcdb5db2264c368df4eff1b3a4395b7f713ae3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
