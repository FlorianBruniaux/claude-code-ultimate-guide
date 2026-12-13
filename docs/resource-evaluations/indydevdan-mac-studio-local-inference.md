# IndyDevDan: Mac Studio local inference

**Source:** [My M5 Ultra 512GB Mac Studio STATS: Perf, Cost, OWNERSHIP](https://www.youtube.com/watch?v=NiFJ-ooQJIo), published December 7, 2026. Automatic English captions reviewed December 10, including the closing remarks. Slide values were not independently transcribed or reproduced.

**Assessment:** 3/5. Useful operator demonstration and a concrete ownership-versus-cost discussion. Suitable for a bounded case study and benchmark questions, not a hardware recommendation or performance ranking.

## Evidence and integration

| Caption-backed observation | Evidence limit | Guide treatment |
|---|---|---|
| Ten agents with context windows up to roughly 250K, 07:00-08:15 | No proof that all ten decode simultaneously or retain single-agent latency | Capacity demonstration, not accepted-task throughput |
| Slower generation and agents taking turns around 15:00 | No per-agent latency distribution or task-success comparison established | Require p95 TTFT, queueing, useful task throughput and actual request concurrency |
| Projected 28-year payback with one agent, 4.3 years with ten always active, 23:15-26:59 | Speaker's projection, not observed savings or a matched quality comparison | Attribute the numbers and require paid spend actually displaced |
| Local traces and ownership argument, 27:00-31:30 | A local model alone does not establish the behavior of tools, gateways or fallbacks | Keep the data-handling boundary explicit |
| Keeps frontier models for difficult work, 22:00 and 30:00 onward | No measured successful-task routing rate supplied | Include fallbacks and retries in the proposed comparison |

The video's general allegation about providers reusing data despite retention commitments is not substantiated by the reviewed captions and is not adopted. Buying more hardware in anticipation of future models is a forecast, not an established inference capability.

## Technical challenge

The split-host proposal is the guide's comparison to test, not a result from the video. CUDA/vLLM is not presumed faster than MLX, which can also batch. A smaller VRAM budget can force a different model or offload and invalidate a throughput-only comparison. Session count must be separated from simultaneous inference requests. LAN API traffic must not be described as pooling memory across machines. Cost per accepted task requires the same acceptance tests and must include retained cloud usage and both hosts.

## Decision

Selective integration in [Local vs cloud](../../guide/ecosystem/local-vs-cloud-inference.md#one-machine-for-a-small-team): one reported-capacity row, a dated case discussion, a proposed split-host benchmark, and a correction of the earlier unqualified absence of multi-agent observations. Existing historical prices remain dated. No hardware, server or model was benchmarked for this update.
