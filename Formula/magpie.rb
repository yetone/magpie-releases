class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6302/magpie-cli-darwin-arm64"
      sha256 "f57a42afc459fa78e23252115644540a0e46a624476eb136b0126f025cbd75c7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6302/magpie-cli-darwin-amd64"
      sha256 "99e4b3671cf875313412534118429fbcb16e1ecf3ebebddd6939bf11927049f0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6302/magpie-cli-linux-arm64"
      sha256 "10907c5022546ae8a77d7c3ba3261139d83d4368f064da89974b2f49c0138c3c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6302/magpie-cli-linux-amd64"
      sha256 "4ea3b455456971df318834462d499ee1df392b72a6a54299c492f72e6ebe5060"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
