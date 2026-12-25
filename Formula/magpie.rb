class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7662/magpie-cli-darwin-arm64"
      sha256 "070a3a908141916f6cc4f060d6de9882d9536dc6888269ade57731b002609526"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7662/magpie-cli-darwin-amd64"
      sha256 "e376beb58497895ef811e0abffa78e980d7e12eea4193578712983d6367d4504"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7662/magpie-cli-linux-arm64"
      sha256 "95bcd620fa50f2765f4ad2ac052145aa4cecd9590ff510d6e4fe51de6c28d844"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7662/magpie-cli-linux-amd64"
      sha256 "9bfcafd3c6d8a935ba665925cac512ecc3ca6331042690d9a96ac096b2586200"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
