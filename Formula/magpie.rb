class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7888/magpie-cli-darwin-arm64"
      sha256 "fa0c8db975cdfe76f9b160cfef90db12721921e08a26eb27ed66bb7a07fc8185"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7888/magpie-cli-darwin-amd64"
      sha256 "58841d2b965f062675d480fcfbc4adbeb0898e60a36fa95fc60147c26665897e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7888/magpie-cli-linux-arm64"
      sha256 "4c85a4eef101cdb2019b420c956030c3213cf3a8afc06151b0b5117ce97f7e88"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7888/magpie-cli-linux-amd64"
      sha256 "c7f164fd84e60a69277f4cd03fc5e3759b669059f543fd9f24003efd431b5e02"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
