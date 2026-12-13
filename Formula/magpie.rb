class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6346/magpie-cli-darwin-arm64"
      sha256 "892fa3959ee6bb099a046e0025fffcbed4e0efbba84c453d353bace8195be9d5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6346/magpie-cli-darwin-amd64"
      sha256 "49125f034c18d695c333eab429d5b4e35c94fa73b18ad36383e1631dbdf3ae99"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6346/magpie-cli-linux-arm64"
      sha256 "21dc6aa7be425e9f48c167c0e52e5b87abc9d5a6575f1dd5244600560086f513"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6346/magpie-cli-linux-amd64"
      sha256 "2926a480c845f1fe32fbe3b07b6a9eb06d2e850a65a970698f50a72fab51752b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
