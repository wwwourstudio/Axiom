# Axiom actual local math-team package
Author: Uncle Ted. Dec 24 2026 UTC.

**Actual implementation, not simulation.** Offline Node CLI reads exact saved shared checkpoint SHA256 e9f1dea9b102881663fc30d8103da3f0bed53b7e96a7fe9489ff2b7d897d0872, validates schema, 10 adapter IDs, finite bounded dimensions and digest, models rank only four allowed tactics for fixed educational task IDs. Each proof attempt invokes the pinned Lean kernel and audits exact theorem axioms. Without Lean, prediction is explicitly unverified. No arbitrary user code, shell instruction or network tool; no provider API, external storage or commercial distribution. All ten actual experimental adapters loaded from one base, sequential execution, no claim of 10 independent general AI models or doctorates.

Cloud Linux, actual Lean 4.37.0-rc2. Ran 10 live selected-tactic checks with ten individually loaded adapters (8 previous held-family, 2 prior train exercises) in 12.81 s: 10/10 native verified on first try, 10 compiler invocations, actual approved axioms, all selected simp. These are fresh executions of known task bank, not new held-out proof questions or evidence of better generalization than fixed simp. Four regression tests passed, incl checkpoint tampering, unknown IDs, disallowed tactic, prediction unverified, real Lean invocation. Mac earlier ran actual CPU instancing and training, but this real native proof run is cloud, not Mac or GPU. Model checkpoint 27,159 JSON bytes, shared once. No trained JEPA candidate here. Keep experimental status; next hard verified exam, training signal that beats simp, teacher training based on actual student transitions.

Code: runner 2d8964b949b7bac741e95308dad8b8baaf0306c7, local CLI 9d61f873c2faaabf91d6a888751a8402b683ec74, tests d3faf19fed69683d61be93bb7fb3742f9ad9b5b2. Reproduce from private repo root:
```sh
node kits/math-school/local-agent.mjs list
node kits/math-school/local-agent.mjs predict list-reverse experimental-4
AXIOM_LEAN_BIN=/path/to/pinned/lean node kits/math-school/local-agent.mjs run list-reverse experimental-4
AXIOM_LEAN_BIN=/path/to/pinned/lean node --test kits/math-school/local-agent.test.mjs
```

Actual test run evidence (digests and selected scores are not calibrated probabilities):
```json
{
  "elapsedMs": 12809.301793999999,
  "results": [
    {
      "agent": "experimental-1",
      "task": "list-nil",
      "split": "test",
      "rank": [
        {
          "tactic": "simp",
          "score": 0.9999050929555698
        },
        {
          "tactic": "intros; omega",
          "score": 0.9737294550327096
        },
        {
          "tactic": "decide",
          "score": 0.5625096627063192
        },
        {
          "tactic": "rfl",
          "score": 0.03373988246831623
        }
      ],
      "proofVerified": true,
      "attempts": 1,
      "axioms": [
        "propext",
        "Quot.sound"
      ],
      "sourceHashes": [
        "8e5e0eaf7d0c70ce51928f6de5d66fed7a3000934f8760e089d01b496e9d1785"
      ],
      "statementHash": "d62efb9266373b6584504d1185f703b7679a7d01798092fb46013745c9c7314d",
      "compiler": "Lean (version 4.37.0-rc2, x86_64-unknown-linux-gnu, commit 97c12b4b3a30da846df0acb6ea9bedffa21428ea, Release)"
    },
    {
      "agent": "experimental-2",
      "task": "list-length",
      "split": "test",
      "rank": [
        {
          "tactic": "simp",
          "score": 0.9999777417435038
        },
        {
          "tactic": "intros; omega",
          "score": 0.9977172799955717
        },
        {
          "tactic": "decide",
          "score": 0.8269427688972572
        },
        {
          "tactic": "rfl",
          "score": 0.28081840059558266
        }
      ],
      "proofVerified": true,
      "attempts": 1,
      "axioms": [
        "propext",
        "Quot.sound"
      ],
      "sourceHashes": [
        "345c0e5a467a98ef1c7f735d1881a2f45d8c6316aca839d405400dc7e146d720"
      ],
      "statementHash": "0cad5bbc9e6b1c164107653248ea2ae0046dce0e64505f75a448311afbb8e723",
      "compiler": "Lean (version 4.37.0-rc2, x86_64-unknown-linux-gnu, commit 97c12b4b3a30da846df0acb6ea9bedffa21428ea, Release)"
    },
    {
      "agent": "experimental-3",
      "task": "list-map-id",
      "split": "test",
      "rank": [
        {
          "tactic": "simp",
          "score": 0.9999591451646962
        },
        {
          "tactic": "intros; omega",
          "score": 0.9934024013922883
        },
        {
          "tactic": "decide",
          "score": 0.6289214001810403
        },
        {
          "tactic": "rfl",
          "score": 0.09586921019071656
        }
      ],
      "proofVerified": true,
      "attempts": 1,
      "axioms": [
        "propext",
        "Quot.sound"
      ],
      "sourceHashes": [
        "7c9eaa175ea59abeee22134ff824059e29140c038b305b9c84c7633b3fa223c7"
      ],
      "statementHash": "3843cd077a4e78fbb2e6d62a8d4494e7cc4da7f7ee782ec99e30d48bc0171a7e",
      "compiler": "Lean (version 4.37.0-rc2, x86_64-unknown-linux-gnu, commit 97c12b4b3a30da846df0acb6ea9bedffa21428ea, Release)"
    },
    {
      "agent": "experimental-4",
      "task": "list-reverse",
      "split": "test",
      "rank": [
        {
          "tactic": "simp",
          "score": 0.9999347928923961
        },
        {
          "tactic": "intros; omega",
          "score": 0.9855012540275024
        },
        {
          "tactic": "decide",
          "score": 0.5253938866606452
        },
        {
          "tactic": "rfl",
          "score": 0.04434260204909311
        }
      ],
      "proofVerified": true,
      "attempts": 1,
      "axioms": [
        "propext",
        "Quot.sound"
      ],
      "sourceHashes": [
        "6ca6b502c10c2289dc69b5bef41b4df724ead54337c42ccb2a5a8d2d1b23db1f"
      ],
      "statementHash": "bab5ef26ed416a28bfd1c051a4c0f2fa00981c2045e9628465fa46b84b936d9a",
      "compiler": "Lean (version 4.37.0-rc2, x86_64-unknown-linux-gnu, commit 97c12b4b3a30da846df0acb6ea9bedffa21428ea, Release)"
    },
    {
      "agent": "experimental-5",
      "task": "option-some",
      "split": "test",
      "rank": [
        {
          "tactic": "simp",
          "score": 0.9999018893730421
        },
        {
          "tactic": "intros; omega",
          "score": 0.9757639062149833
        },
        {
          "tactic": "decide",
          "score": 0.6590604563423516
        },
        {
          "tactic": "rfl",
          "score": 0.04340909360036103
        }
      ],
      "proofVerified": true,
      "attempts": 1,
      "axioms": [
        "propext",
        "Quot.sound"
      ],
      "sourceHashes": [
        "9d97f3e568e6e57dda2d41147498140b4654565e3bed1b66699eb527e77904bb"
      ],
      "statementHash": "825bac32a5e974b8686b2253f1b1ddde145da86f77cf33c2b4f583c51edca5ea",
      "compiler": "Lean (version 4.37.0-rc2, x86_64-unknown-linux-gnu, commit 97c12b4b3a30da846df0acb6ea9bedffa21428ea, Release)"
    },
    {
      "agent": "experimental-6",
      "task": "option-none",
      "split": "test",
      "rank": [
        {
          "tactic": "simp",
          "score": 0.9998722937181357
        },
        {
          "tactic": "intros; omega",
          "score": 0.9681316149084788
        },
        {
          "tactic": "decide",
          "score": 0.6518204286975895
        },
        {
          "tactic": "rfl",
          "score": 0.037442831193036034
        }
      ],
      "proofVerified": true,
      "attempts": 1,
      "axioms": [
        "propext"
      ],
      "sourceHashes": [
        "c27f6d362215ce2394cf55ac21c39b52498ec3d3dc9b893b24638d36b0da0ce7"
      ],
      "statementHash": "bdbf80aa57c58464cf7f60b71b268da89758dd72a204a1f0907758b626f9a5d9",
      "compiler": "Lean (version 4.37.0-rc2, x86_64-unknown-linux-gnu, commit 97c12b4b3a30da846df0acb6ea9bedffa21428ea, Release)"
    },
    {
      "agent": "experimental-7",
      "task": "option-map",
      "split": "test",
      "rank": [
        {
          "tactic": "simp",
          "score": 0.9999347336777074
        },
        {
          "tactic": "intros; omega",
          "score": 0.9877100191307103
        },
        {
          "tactic": "decide",
          "score": 0.795932971156018
        },
        {
          "tactic": "rfl",
          "score": 0.10069016414038913
        }
      ],
      "proofVerified": true,
      "attempts": 1,
      "axioms": [
        "propext",
        "Quot.sound"
      ],
      "sourceHashes": [
        "2c3de17e45fe0a33e648b640d4d620bea50974ef83e193c6b75a60e9b981091c"
      ],
      "statementHash": "7c53044308ef0bb9892b2de1ce28729382812076e3b3043a1674e7e27f806fe8",
      "compiler": "Lean (version 4.37.0-rc2, x86_64-unknown-linux-gnu, commit 97c12b4b3a30da846df0acb6ea9bedffa21428ea, Release)"
    },
    {
      "agent": "experimental-8",
      "task": "option-concrete",
      "split": "test",
      "rank": [
        {
          "tactic": "simp",
          "score": 0.9998470441888561
        },
        {
          "tactic": "intros; omega",
          "score": 0.9600516623607472
        },
        {
          "tactic": "decide",
          "score": 0.7097366213791091
        },
        {
          "tactic": "rfl",
          "score": 0.043668333806866765
        }
      ],
      "proofVerified": true,
      "attempts": 1,
      "axioms": [
        "propext"
      ],
      "sourceHashes": [
        "0597a56b98d126ad6db1376acd8a3f4cd2861c8e5d7673717ca48e48ece8462e"
      ],
      "statementHash": "08696dd58603da40645cb517730b278717549e985625aa5457f44a2de227c6ff",
      "compiler": "Lean (version 4.37.0-rc2, x86_64-unknown-linux-gnu, commit 97c12b4b3a30da846df0acb6ea9bedffa21428ea, Release)"
    },
    {
      "agent": "experimental-9",
      "task": "nat-order",
      "split": "train",
      "rank": [
        {
          "tactic": "simp",
          "score": 0.9996417244802858
        },
        {
          "tactic": "intros; omega",
          "score": 0.9164107695437791
        },
        {
          "tactic": "decide",
          "score": 0.0764010425667575
        },
        {
          "tactic": "rfl",
          "score": 0.004129011256166155
        }
      ],
      "proofVerified": true,
      "attempts": 1,
      "axioms": [
        "propext",
        "Quot.sound"
      ],
      "sourceHashes": [
        "140a6f2a797953a29330fdcf9c40affa70e3e109723b73ab96e870a7f0742e5e"
      ],
      "statementHash": "ccfac4c7b8bc33fa9ed765fe23523f6841c830bde4622dda10c00c41a00cf1b9",
      "compiler": "Lean (version 4.37.0-rc2, x86_64-unknown-linux-gnu, commit 97c12b4b3a30da846df0acb6ea9bedffa21428ea, Release)"
    },
    {
      "agent": "experimental-10",
      "task": "int-cancel",
      "split": "train",
      "rank": [
        {
          "tactic": "simp",
          "score": 0.999693751221526
        },
        {
          "tactic": "intros; omega",
          "score": 0.9344977432801836
        },
        {
          "tactic": "decide",
          "score": 0.07902645142517058
        },
        {
          "tactic": "rfl",
          "score": 0.0058133381006530635
        }
      ],
      "proofVerified": true,
      "attempts": 1,
      "axioms": [
        "propext",
        "Quot.sound"
      ],
      "sourceHashes": [
        "4aba5354ed8cc2714725dfedb2aba2dbfda4a06e1a66a582f41b257fb8a7602a"
      ],
      "statementHash": "4d3f46cf32d761817895f283a2e9ebc3d0b0c702c9d863bad1ef403f8ac8c06b",
      "compiler": "Lean (version 4.37.0-rc2, x86_64-unknown-linux-gnu, commit 97c12b4b3a30da846df0acb6ea9bedffa21428ea, Release)"
    }
  ]
}
```
