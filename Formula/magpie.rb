class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8243/magpie-cli-darwin-arm64"
      sha256 "04b7bb845dc9c9563bcbec3967691d5aec213f83be11a57b89ebd16659b92166"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8243/magpie-cli-darwin-amd64"
      sha256 "ef8c8da0fc8611e46866a622a797efc493322af081f25355639fceef0b2f7f6f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8243/magpie-cli-linux-arm64"
      sha256 "bf453bf89512836e9a00b61347d88ea3952018a55694ac472245f8a572d28150"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8243/magpie-cli-linux-amd64"
      sha256 "ecb986027023e9703cf032f27bd25661fe9905a96f0aec7b9c92def6083b735e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
