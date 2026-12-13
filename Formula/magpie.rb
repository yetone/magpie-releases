class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6349/magpie-cli-darwin-arm64"
      sha256 "4f2c30b7ac37b5820114a7c90e2b0df0a23794e11835100188a1e639fccac30c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6349/magpie-cli-darwin-amd64"
      sha256 "f7ed6643e64db7ff94c963407cad4a27c00abd535c6aabdcced3e317692d1ebb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6349/magpie-cli-linux-arm64"
      sha256 "4a96d6dccd639df791c526a6caa73c0cb2780e62f20ac894214b079b0ed13ac7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6349/magpie-cli-linux-amd64"
      sha256 "4b001f6875a86c6c54933befee9e7af421cdb494a88302447338b5fc96b3ae2b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
