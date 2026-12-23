class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7208/magpie-cli-darwin-arm64"
      sha256 "1216cd0b4b64c44529d823a587104ba9afc4976b43cfb2eccf1ddd3bd527e1b0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7208/magpie-cli-darwin-amd64"
      sha256 "dd4bec8cebb3214e9e4b3365592ac9e16efdc1a3789458a2b9c8d6a6b9041fc4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7208/magpie-cli-linux-arm64"
      sha256 "aa9c728336470219452cffad2e7ccd733290d1763ccd516078906798fafdc3d3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7208/magpie-cli-linux-amd64"
      sha256 "854b3a0c4e7ac0cd14e26eeea38f1fd978c0af82de5d290b09ec6323606f571b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
