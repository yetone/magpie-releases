class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5626/magpie-cli-darwin-arm64"
      sha256 "228d8c73a74c2e10eb805121a723fb658e9c05f191a86565cfcedd8b9f21dde8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5626/magpie-cli-darwin-amd64"
      sha256 "7f699fc1f65d53ec06f1fa53d707661a03dcecdfbb5f79f226121a6e2a13f7d3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5626/magpie-cli-linux-arm64"
      sha256 "a3a722a54ed2417a0675457403782500589772cb72fb0c6a1c9fb295db5aa136"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5626/magpie-cli-linux-amd64"
      sha256 "436f440eb2a5ab43acea4e64b73bb665651b0c19e2daecc79e4f263ab753fc57"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
