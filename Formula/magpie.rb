class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5602/magpie-cli-darwin-arm64"
      sha256 "dcd401e3024594048c4df218c5a55b8663b8b1822e3cd48a68ad6a9be4651ea2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5602/magpie-cli-darwin-amd64"
      sha256 "c329606d9d5745e9752f5810e3cc35827d23ec1705f31982d34c979f366fd090"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5602/magpie-cli-linux-arm64"
      sha256 "cc203072f37b656ad952b7742fbea19776b1364c4421a50276f4031894982832"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5602/magpie-cli-linux-amd64"
      sha256 "ec2b570320a02150efd0af74c72e55f153353014c7e89c552a1ef2b088e8b88b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
