class Agnt5 < Formula
  desc "CLI for AGNT5, a runtime for production-ready AI agents"
  homepage "https://agnt5.com"
  version "20261214-1e0b93"

  on_macos do
    on_arm do
      url "https://cdn.agnt5.com/cli/20261214-1e0b93/agnt5-darwin-arm64"
      sha256 "2f13045cf1f50c49208529495963f56ee303e1f1d61a92d09fd2780da1a5d5b8"
    end
    on_intel do
      url "https://cdn.agnt5.com/cli/20261214-1e0b93/agnt5-darwin-amd64"
      sha256 "ee4765d6631968b2112764eb329ced5417defbd7cd65eaf1ae7fbc88c0893f50"
    end
  end

  on_linux do
    on_arm do
      url "https://cdn.agnt5.com/cli/20261214-1e0b93/agnt5-linux-arm64"
      sha256 "77a681e3732f4f2025418ca83dbc049c54c4df1edddef24ce238255245e7b3d4"
    end
    on_intel do
      url "https://cdn.agnt5.com/cli/20261214-1e0b93/agnt5-linux-amd64"
      sha256 "e56fa6c9a13a6e050411a582227cda2d73eac84b318c16187a52a4fe8176d606"
    end
  end

  def install
    bin.install Dir["agnt5-*"].first => "agnt5"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agnt5 version")
  end
end
