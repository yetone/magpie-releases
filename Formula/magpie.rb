class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6391/magpie-cli-darwin-arm64"
      sha256 "32a2bc9685b3059182b0d8d4f8b9f2908f36e37fdb4512e3cf7a33b69f596123"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6391/magpie-cli-darwin-amd64"
      sha256 "45a63b07a880933c193c696cb235c7e1c3d8202fedc644a4dbb3511ee78abe33"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6391/magpie-cli-linux-arm64"
      sha256 "9d45079eab2cfe5e397620f29c784a3b6cc194c944f265ab3de52e73d4fe6bba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6391/magpie-cli-linux-amd64"
      sha256 "b41381dd970870fadc45baff734e09d451371c6f88bebb336fef0d8ed518bc54"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
