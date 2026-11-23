class Rdc < Formula
  desc "Rossum Deployment as Code -- CLI for snapshotting and deploying Rossum.ai configurations"
  homepage "https://github.com/mrtnzlml/rdc"
  version "0.17.0"
  license "WTFPL"

  on_macos do
    on_arm do
      url "https://github.com/mrtnzlml/rdc/releases/download/v0.17.0/rdc-0.17.0-aarch64-apple-darwin.tar.gz"
      sha256 "1c77e31e189f797f3f20598d0a19f3db8e99abb3bd5bc6bfa93831aa06f6a0fe"
    end
    on_intel do
      url "https://github.com/mrtnzlml/rdc/releases/download/v0.17.0/rdc-0.17.0-x86_64-apple-darwin.tar.gz"
      sha256 "7fb3220637c0d2a904062dcc68b3f9b571bbe51e5d3e5d59ecfded1fb665a831"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mrtnzlml/rdc/releases/download/v0.17.0/rdc-0.17.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e9cb2d4391ef69dda3d8092c25b9058270f6ec19f2128298673ad9a51cb5ae82"
    end
  end

  def install
    bin.install "rdc"
    # rdc uses clap_complete's dynamic completions: COMPLETE=<shell> rdc
    # emits the registration script. :clap is Homebrew's predefined
    # format for exactly that protocol (bash/zsh/fish by default).
    generate_completions_from_executable(bin/"rdc", shell_parameter_format: :clap)
    # clap's zsh script only registers the completer (it is written for
    # `source <(COMPLETE=zsh rdc)`); autoloaded from fpath as _rdc, the
    # first TAB of a session would no-op. Invoke the completer too.
    (zsh_completion/"_rdc").append_lines "_clap_dynamic_completer_rdc"
  end

  test do
    assert_match "rdc", shell_output("#{bin}/rdc --version")
  end
end
