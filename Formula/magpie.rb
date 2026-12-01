class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5312/magpie-cli-darwin-arm64"
      sha256 "26ebe590392e9ffa213770b10f38e1a1d8e0976da8029d06fe03fbd0e995945e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5312/magpie-cli-darwin-amd64"
      sha256 "a54ac559369882d2dbcb22f4a374769713af17fd580fca238b686ddd4ce7a624"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5312/magpie-cli-linux-arm64"
      sha256 "ed0f05a1a2173661e87b9ae18fef3dccfa4210ae1ed466b5af72c59bac634a6d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5312/magpie-cli-linux-amd64"
      sha256 "432131228e33465f5dcce32f4b15cdb687a4e12578c6a721c3d5531e571cde4e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
