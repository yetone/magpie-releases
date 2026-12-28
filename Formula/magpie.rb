class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7927/magpie-cli-darwin-arm64"
      sha256 "ccb5d8b3dee1e4258aed8f919cc3ee6d78555003a9e1a13c0c07c8ff78a1f062"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7927/magpie-cli-darwin-amd64"
      sha256 "f377a2d78f461454b1f027225431fd758339656d75be8f7eb960764fda618a6f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7927/magpie-cli-linux-arm64"
      sha256 "94950b8c56af942435d140138305bc29d999e10611d7b5920a4a8f77b82c5ed0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7927/magpie-cli-linux-amd64"
      sha256 "8fb9309c138169f6347c0728ec0a4dd5a61fdfe36c30db4a2b7e96240b2266f3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
