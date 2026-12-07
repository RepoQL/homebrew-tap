# Rendered by RepoQL.Core's publish workflow (build/homebrew/render-formula.sh).
# Do not edit the rendered copy in the tap by hand — the next release overwrites it.
class Rql < Formula
  desc "Structural code index that gives coding agents extra senses"
  homepage "https://repoql.com"
  version "1.7.27"

  livecheck do
    # FormulaAudit/LivecheckUrlSymbol misfires here: it treats the first `url`
    # call in the body — this one — as the stable url and suggests `url :stable`
    # against itself. The real stable urls live in the on_* blocks below and are
    # versioned, so they cannot drive livecheck. Audit waives that one cop via
    # --except-cops (inline disables are rejected by `brew audit`).
    url "https://downloads.repoql.ai/latest/version.txt"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    on_arm do
      url "https://downloads.repoql.ai/1.7.27/osx-arm64/rql-1.7.27-osx-arm64.tar.gz"
      sha256 "c5e1c4e50c57df7cadfe4526da2d8f4b71d9a33832ffa8616fcc3dcbd117d90a"
    end
    on_intel do
      url "https://downloads.repoql.ai/1.7.27/osx-x64/rql-1.7.27-osx-x64.tar.gz"
      sha256 "0bf8991dd9348718696134a0d1f552c2b1728f83fa2dae55888bc40bd848332e"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.repoql.ai/1.7.27/linux-arm64/rql-1.7.27-linux-arm64.tar.gz"
      sha256 "a086f52c678252958b695b4830e06aaac461ec6fedfbf6d5d95ba6c5709ab9cc"
    end
    on_intel do
      url "https://downloads.repoql.ai/1.7.27/linux-x64/rql-1.7.27-linux-x64.tar.gz"
      sha256 "9ba392b74c26eec7862afac8cc4c0dc4f29fe009b713a62e1b531ecfcb4a9482"
    end
  end

  def install
    bin.install "rql"
  end

  def caveats
    <<~EOS
      Run `rql install` to set up agent integrations.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rql --version")
  end
end
