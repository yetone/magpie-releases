class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6040/magpie-cli-darwin-arm64"
      sha256 "c10ad54be0c737e7b564b70984dbc5a4f316269cdf60b02f36ada939b103c4e3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6040/magpie-cli-darwin-amd64"
      sha256 "cef4edaeed566c35c64025a75d01174a624e40158451f95f6c3e8515fb54bd13"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6040/magpie-cli-linux-arm64"
      sha256 "e0334002f2b95b240cc3afc9a9af6057166e28c4a011bd7efd467b79c1b2a939"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6040/magpie-cli-linux-amd64"
      sha256 "2fe9cd6777c148ada585981c5690b165cab59236139dc7fb20865ee8d47ae068"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
