class Agnt5 < Formula
  desc "CLI for AGNT5, a runtime for production-ready AI agents"
  homepage "https://agnt5.com"
  version "20270101-ec963c"

  on_macos do
    on_arm do
      url "https://cdn.agnt5.com/cli/20270101-ec963c/agnt5-darwin-arm64"
      sha256 "4cda53b7cd8c7940b662b9674f9ff7603d6f93f8b058d7ee8ee2c579542eeedb"
    end
    on_intel do
      url "https://cdn.agnt5.com/cli/20270101-ec963c/agnt5-darwin-amd64"
      sha256 "8a3da5518b62b42b2473c9f08417c22f83dd394ba2f764897a888ebdfc2f7947"
    end
  end

  on_linux do
    on_arm do
      url "https://cdn.agnt5.com/cli/20270101-ec963c/agnt5-linux-arm64"
      sha256 "1df690e8db134cede8ee703b7f40bf42713f5e945012f6e6a2612a44612e2ec8"
    end
    on_intel do
      url "https://cdn.agnt5.com/cli/20270101-ec963c/agnt5-linux-amd64"
      sha256 "bf632c7ff2cd7cea374ec5e4c8d7a4bb432b83beaa7907f5b4f7559d85311722"
    end
  end

  def install
    bin.install Dir["agnt5-*"].first => "agnt5"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agnt5 version")
  end
end
