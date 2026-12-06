class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5856/magpie-cli-darwin-arm64"
      sha256 "3f5b2bc4a16eb2dca8470608ecf12f1710cdbd3cd0290c4cf53ff0941a3307e7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5856/magpie-cli-darwin-amd64"
      sha256 "88fb513142f3acfdbbe7a35d7ddc53e810da6a525ce5d1efa725b86ce781ab5e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5856/magpie-cli-linux-arm64"
      sha256 "c7507e29a83574cd2e4fe2042a20d4b20b982f4a30e63c6a23a804ef294104e7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5856/magpie-cli-linux-amd64"
      sha256 "77da702d1be1b4964a8ff9dd5e4b112d4246a15f70f4e6e19c14e40fb24e9724"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
