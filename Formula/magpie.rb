class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6429/magpie-cli-darwin-arm64"
      sha256 "f8a0efbfaa106285a8046be1d491b29c252f700866cb96200eb893fd0f06986e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6429/magpie-cli-darwin-amd64"
      sha256 "01931d9375b6ddf73f69a7fc1acfe7212831906dccfeea712b30ae42e3b21491"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6429/magpie-cli-linux-arm64"
      sha256 "8a722e9ab610ef32b4ac66e6916de7113fa35ed4ee30f04878c93748a334c8ee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6429/magpie-cli-linux-amd64"
      sha256 "cddcaa41ac65407b35fadefa20cb5349c8ac95b6840d2c10a9240275b1f460d4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
