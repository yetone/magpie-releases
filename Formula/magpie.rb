class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7098/magpie-cli-darwin-arm64"
      sha256 "a4ec5e3d90714138b9f7c0b8d6b5c71a9260e680b2de02bd95c897edd7217865"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7098/magpie-cli-darwin-amd64"
      sha256 "6f25cb2fef2b0b69ffe5f41ee7532953a923a7d93ea85dbf415e00872c9e452b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7098/magpie-cli-linux-arm64"
      sha256 "e318f72e965f7fa3b02b512aab64c1fc8c1e48985bf46b305a0de0c99f89ad66"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7098/magpie-cli-linux-amd64"
      sha256 "5cd8b0c32a34d1838c3bab580e2e9774c4ce15145ba64731b3bbb3750dbb8a51"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
