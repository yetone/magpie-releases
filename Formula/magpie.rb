class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6776/magpie-cli-darwin-arm64"
      sha256 "ae0ac17c455d904fb5be8458a1cf754986bd66ed700b6c975235065a15bfccd1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6776/magpie-cli-darwin-amd64"
      sha256 "4281f3a5f0efce405cef0f304e6ef8b4914ff236514febf9db7694c33509dd7c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6776/magpie-cli-linux-arm64"
      sha256 "2ed45f5c70a8478f664afc614abc5c3eca5edfe331dbc9ca37ccced3788b9f41"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6776/magpie-cli-linux-amd64"
      sha256 "4e4659539458ff59094315ae69ae19caa324dce41a4467a99a451094e0014991"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
