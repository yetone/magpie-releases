class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5148/magpie-cli-darwin-arm64"
      sha256 "1bb5b82978ff96dce8db405d7a664f4e6aa9adeb35f5d721285d37dd21db41e9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5148/magpie-cli-darwin-amd64"
      sha256 "71c13c9e646806f08e47849e22035c56819485d495bc81c94b01b94d6c5b5839"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5148/magpie-cli-linux-arm64"
      sha256 "5bcfdf589dc2609ce6de55a6fdb87db619b3fd515c4a4acc83944455451f1ba9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5148/magpie-cli-linux-amd64"
      sha256 "83ec01c55627bbf8394e243800c11d120cde76b019dc56a26dfbdb1b886e2d42"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
