class JenklodBatman < Formula
  desc "Jenkins TUI: watch jobs, search all folders and run build macros from a terminal"
  homepage "https://github.com/krank56/jenklod-batman"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/krank56/jenklod-batman/releases/download/v0.6.0/jenklod-batman_v0.6.0_darwin_arm64.tar.gz"
      sha256 "d9359ea95c99eff6178c0032244a500d565b2f16eaaa3a5adce833145b6d8060"
    end
    on_intel do
      url "https://github.com/krank56/jenklod-batman/releases/download/v0.6.0/jenklod-batman_v0.6.0_darwin_amd64.tar.gz"
      sha256 "b95b18c7d261715cebcc201baac0af22027ec443cfcf5c03f300cc94c36c34d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/krank56/jenklod-batman/releases/download/v0.6.0/jenklod-batman_v0.6.0_linux_arm64.tar.gz"
      sha256 "9a139ff4401fe0232d2eff481eae9a946af8fb8cd54e38eae0336d6c4d643f7d"
    end
    on_intel do
      url "https://github.com/krank56/jenklod-batman/releases/download/v0.6.0/jenklod-batman_v0.6.0_linux_amd64.tar.gz"
      sha256 "c0923166b01cc84cbf01589eefc87f0a0d3b70ad4e53828ee2c8d352350e4c22"
    end
  end

  def install
    bin.install "jenklod-batman"
    bin.install_symlink "jenklod-batman" => "jk"
  end

  test do
    assert_match "jenklod-batman v#{version}", shell_output("#{bin}/jenklod-batman --version")
    assert_match "jenklod-batman v#{version}", shell_output("#{bin}/jk --version")
  end
end
