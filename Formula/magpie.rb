class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7961/magpie-cli-darwin-arm64"
      sha256 "74a425e1228a40f4e31c18a39c56aa9128c2928159d0fb89441de5fa1b230b5f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7961/magpie-cli-darwin-amd64"
      sha256 "dfa17460b150afdd5aa28d8e2258851f179d3bb98003ddcfc28ded4f18b01280"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7961/magpie-cli-linux-arm64"
      sha256 "f32e2e18e6173c1b331cd7158c3798d5a234f6e8dd3c0daa2e38de2763089921"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7961/magpie-cli-linux-amd64"
      sha256 "0ff9639e75ccee27001bbe91ebe01161a36e5fe88458e796443f82953a9fab1e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
