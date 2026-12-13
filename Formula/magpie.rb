class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6398/magpie-cli-darwin-arm64"
      sha256 "a0e24cde7666942d1e34571ced1b65137cdaf1d886db903a259757d05e9a028b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6398/magpie-cli-darwin-amd64"
      sha256 "d8d3c5d9d0ef78c10b1cb85d7cf7e2402861169974370a07ad628882b1cb8c7a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6398/magpie-cli-linux-arm64"
      sha256 "f82d41f9d395b05b4474009eaade73a7cd88c1ad0c235704feaa2cb1bb1e3771"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6398/magpie-cli-linux-amd64"
      sha256 "f5bdbdf799312032d74e1217355ab730b6c01f8b35c76cbc665436ee56250df2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
