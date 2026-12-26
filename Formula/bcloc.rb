class Bcloc < Formula
  desc "Count physical lines of code and comments by language"
  homepage "https://github.com/caspiano/blood-cloc"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/caspiano/blood-cloc/releases/download/v0.1.0/bcloc-0.1.0-macos-arm64.tar.gz"
      sha256 "ef3302cfc9bb92c5ab1d09e5d00d5a2a873bfb799b2e372860e131cb07aef18a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/caspiano/blood-cloc/releases/download/v0.1.0/bcloc-0.1.0-linux-arm64.tar.gz"
      sha256 "b99e1bd66df8a026fb89e6352f1cb7026faa648ea83c5d87e0624a22c847f5b7"
    end
    on_intel do
      url "https://github.com/caspiano/blood-cloc/releases/download/v0.1.0/bcloc-0.1.0-linux-x86_64.tar.gz"
      sha256 "f2a7b71296fbfaa8a647742e731682973cf5cc70d0738ccad0efb69c02db204e"
    end
  end

  def install
    bin.install "bcloc"
    doc.install "LICENSE", "licenses"
  end

  test do
    (testpath/"example.c").write "// comment\nint i;\n"
    assert_equal 1, JSON.parse(shell_output("#{bin}/bcloc --json example.c"))["C"]["code"]
  end
end
