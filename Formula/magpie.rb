class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6389/magpie-cli-darwin-arm64"
      sha256 "6c75d2b68ea5643dbab91cb1a047b27809abe029986b84c0f6b728263030b34b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6389/magpie-cli-darwin-amd64"
      sha256 "a083249df0a81cbdfe894891516dd54c9891b15838edb364e34df13b74b82d15"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6389/magpie-cli-linux-arm64"
      sha256 "41cb6e0c3662c826daf8aaf57e8f38de39fb1e0fe2aab06833f2c9de07593779"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6389/magpie-cli-linux-amd64"
      sha256 "ff34f052dbce84da7c4227bfe513febaaaf7ef1b408806546cf2ffd8d566f6c5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
