class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7056/magpie-cli-darwin-arm64"
      sha256 "2e1c728fa4f412e9d0642a8f0d8fec22bfaf798fec0bc6497666f8b1cc88ad4a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7056/magpie-cli-darwin-amd64"
      sha256 "df109c7257f4576a8994fc234f3375b17712e3f438cd1ab739fe0e2c97c32846"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7056/magpie-cli-linux-arm64"
      sha256 "20a8479f6aae7535b4f85912ae8da715eed820ac0ffc6f95a0f47119abb786ee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7056/magpie-cli-linux-amd64"
      sha256 "253c983c11f9f6679f6a3434d39c150bebd082cc63b94f8550a8587cea9581b9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
