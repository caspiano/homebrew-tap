class Bcloc < Formula
  desc "Count physical lines of code and comments by language"
  homepage "https://github.com/caspiano/blood-cloc"
  version "0.2.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/caspiano/blood-cloc/releases/download/v0.2.1/bcloc-0.2.1-macos-arm64.tar.gz"
      sha256 "2e29c87450e3795021a5b7449f1520dd60076dcee2cfd79cb4b1e3352274dcb3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/caspiano/blood-cloc/releases/download/v0.2.1/bcloc-0.2.1-linux-arm64.tar.gz"
      sha256 "88547ff8a2c634320740eeea806fb312994aa9fe21094987d7aab551657e163a"
    end
    on_intel do
      url "https://github.com/caspiano/blood-cloc/releases/download/v0.2.1/bcloc-0.2.1-linux-x86_64.tar.gz"
      sha256 "6ea00653d01dcf33c0c778a69e161f779809ccd0f8865eae0face5734313a752"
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
