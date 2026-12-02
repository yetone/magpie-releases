class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5354/magpie-cli-darwin-arm64"
      sha256 "71464af804a9559719fd164860fba4d643c4e6bd2656fb4fad406a55d75678c4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5354/magpie-cli-darwin-amd64"
      sha256 "421da2228e18a4ba5faac790734b6a8588f5086d3e2be4bbc3264ee89b7b61ce"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5354/magpie-cli-linux-arm64"
      sha256 "e0913c9253f4f04c9613b108487783e89656e19af45f8f670e64e8e196bed38f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5354/magpie-cli-linux-amd64"
      sha256 "9dfdca6b7a16dcf1e6fa206edfb2437913afda04039e5cfd3026cc86e65b4cb6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
