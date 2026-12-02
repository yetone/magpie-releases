class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5359/magpie-cli-darwin-arm64"
      sha256 "948d68ab10ea79737e4760ae3b376979bf21a49bfa277dd3a8f66def1e0e64d6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5359/magpie-cli-darwin-amd64"
      sha256 "4de1d7514960d2f376b766a3ebb4677b6f615efa2e28a1750647e4f4450c997f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5359/magpie-cli-linux-arm64"
      sha256 "c6c98fb16e85eedd6ed1ddfbf71305ba2535fe9c0c9cec2cbf0fba3164d39844"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5359/magpie-cli-linux-amd64"
      sha256 "414db5017b13f19532ae61d4e713dadeb8d7873abdeb5b9ef5105a4c6ee5ed39"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
