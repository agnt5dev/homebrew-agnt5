class Agnt5 < Formula
  desc "CLI for AGNT5, a runtime for production-ready AI agents"
  homepage "https://agnt5.com"
  version "20261222-127d6e"

  on_macos do
    on_arm do
      url "https://cdn.agnt5.com/cli/20261222-127d6e/agnt5-darwin-arm64"
      sha256 "543a2680d428063ef3b5f197de2cd8ab067d9ab4d534b36675e954ff69362431"
    end
    on_intel do
      url "https://cdn.agnt5.com/cli/20261222-127d6e/agnt5-darwin-amd64"
      sha256 "7d80cda6c9f32c90d9723226242249831abd445c485b54ffd1e69b215585d28e"
    end
  end

  on_linux do
    on_arm do
      url "https://cdn.agnt5.com/cli/20261222-127d6e/agnt5-linux-arm64"
      sha256 "a007982d5bce8ae01a63198adda60d371963148fc5860ca4f4324a45995061a6"
    end
    on_intel do
      url "https://cdn.agnt5.com/cli/20261222-127d6e/agnt5-linux-amd64"
      sha256 "65d05cfbc6bb2306b886d6f06d0237c20f1ac08a76585ae4e23794b3eabff522"
    end
  end

  def install
    bin.install Dir["agnt5-*"].first => "agnt5"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agnt5 version")
  end
end
