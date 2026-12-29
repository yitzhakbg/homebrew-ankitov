class Ankitov < Formula
  desc "Self-hosted multi-user Anki for schools — server + browser dashboard"
  homepage "https://ankitov.com"
  url "https://github.com/yitzhakbg/AnkiTov/archive/refs/tags/v0.7.3.tar.gz"
  sha256 "a2bde30c6506a702b341e1509be6b3750e6fac2d92d2996d00dc397821fa6aa4"
  license "FSL-1.1-ALv2"
  head "https://github.com/yitzhakbg/AnkiTov.git", branch: "main"

  depends_on "rust" => :build

  def install
    # The dashboard and i18n assets are embedded into the binary at compile
    # time (include_str!), so one binary is self-contained.
    system "cargo", "install", *std_cargo_args(path: "backend")
    # cargo install placed `backend` under #{prefix}/bin; stage it next to the
    # launcher + seed packs, then expose a single `ankitov` command.
    libexec.install prefix/"bin/backend"
    libexec.install "packaging/launch/ankitov-launch.sh"
    (libexec/"content/seed").install buildpath/"content/seed/packages"

    # The launcher expects the `backend` binary and content/seed next to
    # itself; wrap it so `brew install` yields a single `ankitov` command.
    (bin/"ankitov").write <<~SH
      #!/bin/sh
      exec "#{libexec}/ankitov-launch.sh" "$@"
    SH
  end

  def caveats
    <<~EOS
      AnkiTov runs in the browser — this installs the server on your Mac.
      Students and teachers connect from any web browser.

        ankitov start      start in background, open http://localhost:5150
        ankitov run        run in the foreground (Ctrl-C stops)
        ankitov classroom  bind to the LAN so students can join
        ankitov stop       stop a background instance

      Data lives in ~/Library/Application Support/AnkiTov.
      For an app-like window, open the dashboard in Chrome or Edge and use
      the browser menu -> "Install AnkiTov" (Mac: Dock, Windows: Start menu).
    EOS
  end

  test do
    output = shell_output("#{bin}/ankitov status 2>&1 || true")
    assert_match "AnkiTov", output
  end
end
