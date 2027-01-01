class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8230/magpie-cli-darwin-arm64"
      sha256 "99dba6baaed0e4d41efd0b2a102f7522eea52a12e195b57cbe65ba9b5ff148ed"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8230/magpie-cli-darwin-amd64"
      sha256 "55e74fce1059877305eec31e51246e42f401e334a2d8627c715e5be4e627f29d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8230/magpie-cli-linux-arm64"
      sha256 "f219f52f9e0b9c791122eddae051f6ac013e04c0820f79a511f0c3b1605ebe12"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8230/magpie-cli-linux-amd64"
      sha256 "bcf6fe5e8012544090caffffb27cf68e77ba9aeaba59dc5f5efdbcf527c3c00b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
