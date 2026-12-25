class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7671/magpie-cli-darwin-arm64"
      sha256 "a977e63c643ff9ac7fc22b3f94cb3868c54623b1c2768d68e116c0f1c6c7dd4d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7671/magpie-cli-darwin-amd64"
      sha256 "b13001cda1fda4b5a38dd92165f56b735bf524c921c8ab5eaf46891194511208"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7671/magpie-cli-linux-arm64"
      sha256 "f9e0e0b77fb6a8e5bb01ddb03be47abaefbbfa55bcbb969e5813a50e4c2a94f6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7671/magpie-cli-linux-amd64"
      sha256 "241704a92ddb66b14439cfb750a3d8f177fef3a05368155b27e4f68badcc4967"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
