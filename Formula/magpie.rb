class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5321/magpie-cli-darwin-arm64"
      sha256 "4f789c183e5fb1966fc3e376b61b0998637f63fbaa9233456739d516c57c729e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5321/magpie-cli-darwin-amd64"
      sha256 "b3d3ac20c021b71884b8e7566816479f7b14e013596959db4a2342e94db14d0b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5321/magpie-cli-linux-arm64"
      sha256 "bb47240d3b4ada79ad2223d2bcc742fa44e2208f6c1d51502d653c542eed8a81"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5321/magpie-cli-linux-amd64"
      sha256 "1adab836cd52c759eefee37bccb11ab818670f1454e1883ad3007a51c8dafa46"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
