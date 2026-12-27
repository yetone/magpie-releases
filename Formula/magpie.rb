class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7858/magpie-cli-darwin-arm64"
      sha256 "2940b753e0d7559c94d1706f2cbe3b8350150e5dd6a4788ef874baac6ef74a48"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7858/magpie-cli-darwin-amd64"
      sha256 "6d59ace2aaa0bcadc5e252f0ba678bcc891bee1513a748af663f25735c556058"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7858/magpie-cli-linux-arm64"
      sha256 "140dd03eb78c1b64f18cea86f5419dc4e4d6306c8caaff3970e50919067ecc44"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7858/magpie-cli-linux-amd64"
      sha256 "60486b131e0f42c9fcda91a49704c9d0c7e966409881fbc4f267de95b8e8404f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
