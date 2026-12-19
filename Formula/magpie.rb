class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6715/magpie-cli-darwin-arm64"
      sha256 "2d12b22ead3551791af9c3c30d4cfab1c72655b09eb288157cc9c65e339fd72d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6715/magpie-cli-darwin-amd64"
      sha256 "cc122ca51b0069e065cbdb2a4ad10a74b734b8d5ca51eca424743d76ccd5a934"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6715/magpie-cli-linux-arm64"
      sha256 "aab322ac6f3ae7a1a5d878a815b09dba7c160a7cb14e77650b4a9efefd843304"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6715/magpie-cli-linux-amd64"
      sha256 "6fb6eef1fe872cb5afdee4614080da1578eebde6c35ecd5eff0d4de1c836b1de"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
