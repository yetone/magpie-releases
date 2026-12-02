class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5380/magpie-cli-darwin-arm64"
      sha256 "c6abe430132baada8056267bef45e8c16e96499d60e150ea929aade25c88f1d6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5380/magpie-cli-darwin-amd64"
      sha256 "f6ff12c431a299ede9986c720b33f741df5741bff914f2b345b741730ba14f11"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5380/magpie-cli-linux-arm64"
      sha256 "2915d3a6b4265cf960de4b97582f922370411aec9efdd1d991ae7fcf6fe84606"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5380/magpie-cli-linux-amd64"
      sha256 "c89f60b7ef7894bfd6a88e09b8158ce124ec37e8051b971ff054d6576447f58b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
