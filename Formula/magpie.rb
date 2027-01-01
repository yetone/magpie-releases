class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8186/magpie-cli-darwin-arm64"
      sha256 "42a9bd0df99fc9b670cc8522ffa8dea7b93632426ab941cca89c20fc0be241fa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8186/magpie-cli-darwin-amd64"
      sha256 "8bfd60bc1a8c6d75e55aecdf37fea5eb9d1a917d065f9194ff07e1b2125170a2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8186/magpie-cli-linux-arm64"
      sha256 "9f37fdf38b69cf3a1dd6b16b0ac2402848b795ea2b20a0155f450fbce4c296ec"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8186/magpie-cli-linux-amd64"
      sha256 "fcf6728ace38b8c7ab1c4155a2cd2b3cdc7d220fe72f127547b8fb282220ec79"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
