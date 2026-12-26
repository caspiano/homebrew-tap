class Bcloc < Formula
  desc "Count physical lines of code and comments by language"
  homepage "https://github.com/caspiano/blood-cloc"
  version "0.2.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/caspiano/blood-cloc/releases/download/v0.2.0/bcloc-0.2.0-macos-arm64.tar.gz"
      sha256 "e8e601d12805f1bc193b0921d910d958140951458add9fa4499f9c3120b838a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/caspiano/blood-cloc/releases/download/v0.2.0/bcloc-0.2.0-linux-arm64.tar.gz"
      sha256 "a7700fa114994d709dd5237277bef63cb36c75dd059f80faa9d1cb3b4c6ee29f"
    end
    on_intel do
      url "https://github.com/caspiano/blood-cloc/releases/download/v0.2.0/bcloc-0.2.0-linux-x86_64.tar.gz"
      sha256 "df22db192b31f2940c19f97f13417ecc2f01c0cac66ee3f167c5cc436d4a743d"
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
