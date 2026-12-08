class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5941/magpie-cli-darwin-arm64"
      sha256 "be4ca552a4535d50b6fbd295d86870dafea1c08fb0d39c0e6bdce9a14aa15de0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5941/magpie-cli-darwin-amd64"
      sha256 "db2779a90826e1bd362bba5b7c5fb4d98aed4ba88ba92a7608ff08f74d5ace55"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5941/magpie-cli-linux-arm64"
      sha256 "79533f2d4429e8c9c344224eaf3ce61ce67ef2e6d158bdd42871db37b9eb9d45"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5941/magpie-cli-linux-amd64"
      sha256 "b9e8cb4e2ad59561929d779c9dbfc2d16a480d02b8e209d50598739bc278af8d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
