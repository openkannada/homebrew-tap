class Kannadi < Formula
  desc "Convert Kannada documents in legacy fonts such as Nudi to Unicode, and back"
  homepage "https://github.com/openkannada/kannadi"
  license all_of: [{ any_of: ["MIT", "Apache-2.0"] }, "CC-BY-SA-4.0"]

  on_macos do
    on_arm do
      url "https://github.com/openkannada/kannadi/releases/download/v0.2.0/kannadi-cli-aarch64-apple-darwin.tar.xz"
      sha256 "22e1b2e56ec267abc2aa87bf279a67f54f211f817173bd2bb9a8a3b1d80c6f65"
    end
    on_intel do
      url "https://github.com/openkannada/kannadi/releases/download/v0.2.0/kannadi-cli-x86_64-apple-darwin.tar.xz"
      sha256 "46105a0c41d9fdbe727314eb4ed02062212d82e32059b8b2cfcf642b82bf2105"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/openkannada/kannadi/releases/download/v0.2.0/kannadi-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "04a5142664007338d8703ac29121a90c152c2429a5bd3bdd8fca04755b684009"
    end
    on_intel do
      url "https://github.com/openkannada/kannadi/releases/download/v0.2.0/kannadi-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "b8ed826238e8c0efca07cf4631131ec62370d539a00c66ffa9bd60885a19f2b2"
    end
  end

  def install
    bin.install "kannadi"
    man1.install Dir["man/*.1"]
    bash_completion.install "completions/kannadi.bash" => "kannadi"
    zsh_completion.install "completions/_kannadi"
    fish_completion.install "completions/kannadi.fish"
  end

  test do
    assert_match "kannadi #{version}", shell_output("#{bin}/kannadi --version")
    (testpath/"a.txt").binwrite "P\xC0\xA3\xC0\xDF\x71\xC0".b
    system bin/"kannadi", "to-unicode", "a.txt", "--out", "out", "--strict"
    assert_equal "ಕನ್ನಡ", (testpath/"out/a.txt").read
  end
end
