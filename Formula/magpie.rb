class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6633/magpie-cli-darwin-arm64"
      sha256 "4876dd6c364b3142151dfded36b0bc27b6bcfeb517fa1e9799c900aeac5025f5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6633/magpie-cli-darwin-amd64"
      sha256 "e410dbfc8266ee74b43e60c004af6c2fafb5d6460a7a04095eb16fd2c6a1c54f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6633/magpie-cli-linux-arm64"
      sha256 "dd00286b45cfd980a3c22af51f1b9964a0959708a5b745a434b84927c2b0460b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6633/magpie-cli-linux-amd64"
      sha256 "6fba7cf2f52d1ce9bc356748f8f48c10fec48f2825d81c740c0cb4925150ae5c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
