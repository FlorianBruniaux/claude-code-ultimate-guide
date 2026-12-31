---
title: "Local vs Cloud: LLM Hardware and Inference Economics"
description: "Compare local hardware, rented GPUs, and cloud APIs. Route coding tasks by data policy, size model and context memory, and test the workflow before buying."
tags: [ecosystem, hardware, local-llm, cloud, cost, benchmarks]
---

# Local vs cloud: LLM hardware and inference economics

> **Reading time**: ≈35 minutes
>
> **Purpose**: Decide which coding requests can run locally or in the cloud, what fits the available hardware, and what to measure before buying or renting capacity.

| Start here | Decision |
|---|---|
| [Route by data policy](#route-each-request-by-data-policy) | Keep restricted or unclassified requests on an approved local endpoint. Permit cloud processing only for approved inputs and destinations. |
| [Size the serving workload](#what-actually-fits-named-models) | Budget for the checkpoint, runtime, context, concurrent requests, and any builds sharing the host. |
| [Test before buying](#test-the-hybrid-workflow-before-buying) | Compare accepted coding tasks on the same fixtures, then replay on the proposed runtime and hardware. |

---

## Table of contents

- [Data Snapshot Date](#data-snapshot-date)
- [Sizing Local Hardware with llmfit](#sizing-local-hardware-with-llmfit)
- [Benchmark Protocol Before You Buy](#benchmark-protocol-before-you-buy)
- [Route Each Request by Data Policy](#route-each-request-by-data-policy)
- [Test the Hybrid Workflow Before Buying](#test-the-hybrid-workflow-before-buying)
- [Fourteen Comparable Hardware Configurations](#fourteen-comparable-hardware-configurations)
- [French Hardware Prices on December 30, 2026](#french-hardware-prices-on-december-30-2026)
- [Local and Cloud Costs at Five to Ten Sessions](#local-and-cloud-costs-at-five-to-ten-sessions)
  - [DeepSeek Flash 1214 throughput](#deepseek-flash-1214-throughput)
  - [Monthly savings needed for the expanded shortlist](#monthly-savings-needed-for-the-expanded-shortlist)
- [Recent Local Coding Tests](#recent-local-coding-tests)
  - [What to measure at five and ten agents](#what-to-measure-at-five-and-ten-agents)
- [Memory Bandwidth, Prefill and ECC](#memory-bandwidth-prefill-and-ecc)
- [What Actually Fits: Named Models](#what-actually-fits-named-models)
- [Which Local Machine for Which Usage](#which-local-machine-for-which-usage)
- [Serving Engine Tuning: vLLM in Production](#serving-engine-tuning-vllm-in-production)
- [Coding Agent Setup: Apple Silicon with MLX](#coding-agent-setup-apple-silicon-with-mlx)
- [Cloud GPU Rental Pricing](#cloud-gpu-rental-pricing)
- [One-Year Cost Projections](#one-year-cost-projections)
- [Power Consumption: Watts, Watt-Hours, Joules per Token](#power-consumption-watts-watt-hours-joules-per-token)
- [Energy Efficiency by Model Architecture](#energy-efficiency-by-model-architecture)
- [Cloud API Throughput: Claude vs GPT-5.6](#cloud-api-throughput-claude-vs-gpt-56)
- [Why Cloud and Local Tokens/Sec Are Not Comparable](#why-cloud-and-local-tokenssec-are-not-comparable)
- [Decision Diagram](#decision-diagram)
- [Decision Framework](#decision-framework)
- [Sizing Self-Hosted Inference for a Team](#sizing-self-hosted-inference-for-a-team)
- [One Machine for a Small Team](#one-machine-for-a-small-team)
- [Worked Example: What I Am Weighing in October 2026](#worked-example-what-i-am-weighing-in-october-2026)
- [Switching Providers at the CLI Level](#switching-providers-at-the-cli-level)

---

## Data snapshot date

The **December 30, 2026** update covers the hybrid workflow, selected model builds, Apple and NVIDIA configuration limits, the GPUwerk Spark rate, [French hardware prices excluding VAT](#french-hardware-prices-on-december-30-2026), [estimated costs for five to ten coding sessions](#local-and-cloud-costs-at-five-to-ten-sessions), and [published DeepSeek Flash 1214 throughput](#deepseek-flash-1214-throughput). Earlier tables and the October worked example retain their original comparison dates.

The **December 31, 2026** review adds [published coding and serving tests](#recent-local-coding-tests) and a [measurement plan for five and ten agents](#what-to-measure-at-five-and-ten-agents). The prices retain their original observation dates.

The historical price, specification, and throughput tables start from **August 2026**, with dated rechecks on **October 1, 2026** (Mac Studio, Strix Halo and Gorgon Halo rows, the bandwidth table, and the small-team section) or on **October 21, 2026** (DGX Spark and GB10 prices, the 64 GB GB10 variant, Strix Halo and Gorgon Halo listings, RTX Spark laptops, and the long-prompt measurements in the bandwidth section) or on **October 22, 2026** (the worked example at the end of the page) or on **October 24, 2026** (the multi-session Qwen3.6-35B-A3B figures in the MLX, small-team and worked-example sections, and the tool-call note under prefix caching) or on **November 3, 2026** (Mac Studio M5 Ultra 256 GB and 512 GB prices on Apple France, the GB10 and Mac Studio prices in the worked example, and the GLM-5.3-Flash and DeepSeek-V4.1-Flash-1017 rows) or on **November 4, 2026** (Nebius spot prices under cloud GPU rental, the per-session throughput note, the Revolut case and the concurrency-per-profile paragraph in the team sizing section). The December 10 addition under [one machine for a small team](#one-machine-for-a-small-team) reviews a December 7 Mac Studio demonstration and proposes a split-host benchmark. It does not refresh the earlier price tables. Memory prices rose sharply through 2026: TrendForce reported conventional DRAM contract prices up 93-98% quarter over quarter in Q1 2026 and forecast another 58-63% in Q2 ([TrendForce, June 1, 2026](https://www.trendforce.com/presscenter/news/20260601-13070.html), not re-read for this revision), so 128 GB-class machines can cost markedly more than at launch. GPU prices move by double digits in weeks, cloud providers reprice without notice, and model families get replaced. Treat the tables as a method to reproduce, not a permanent price list. The queries and CLI commands used to produce this page are included so you can rerun them.

For a live view instead of this fixed snapshot, two trackers update continuously rather than on a fixed schedule: [llm-stats.com](https://llm-stats.com/llm-updates) (benchmark scores, arena votes, and API pricing pulled directly from providers) and [benchlm.ai](https://benchlm.ai/) (401+ models across 46 leaderboard categories, including tokens/sec and time-to-first-token, explicitly excluding algorithmically-generated benchmark data). Neither replaces the hardware-fit math on this page, which still needs `llmfit` against your own target model.

---

## Sizing Local Hardware with llmfit

Before buying anything, check what a given memory budget can actually run. [`llmfit`](https://github.com/AlexsJones/llmfit) (MIT, `brew install llmfit`) detects your hardware and scores its model database for fit, speed, and quality.

```bash
llmfit system                                    # detect current hardware
llmfit --memory 96G --ram 128G fit --json         # simulate a different memory budget
llmfit --memory 96G --ram 128G info "meta-llama/Llama-3.3-70B-Instruct"
```

Two limits to know before trusting its output:

**`--memory` overrides GPU VRAM, `--ram` overrides system RAM. They are not interchangeable.** On a discrete Nvidia GPU, model weights normally reside in VRAM. CPU offload can keep part of the model or MoE experts in system RAM, but every transfer or CPU-computed expert adds a performance cost. The result depends on PCIe bandwidth, host-memory bandwidth, model architecture, and the offload strategy; there is no universal 5 tokens/sec ceiling. On Apple Silicon and AMD's Ryzen AI unified-memory chips, the two numbers should be set equal, because there is only one physical memory pool.

**The tool cannot switch inference backend.** It detects the backend of the machine it runs on (Metal, CUDA, ROCm) and keeps using that backend's speed model even when you override memory size to simulate different hardware. Run it on an Nvidia machine for Nvidia numbers, an Apple Silicon machine for Apple numbers. Simulating an RTX PRO 6000 from a MacBook gives you a correct memory-capacity answer (what fits) and a wrong throughput answer (tokens/sec), because the tool is still computing speed from the Mac's Metal roofline model, not from CUDA.

---

## Benchmark protocol before you buy

A capacity check only answers whether the weights can be loaded. It does not show whether the model remains usable with a real prompt, several users, or the inference backend you plan to run. Test the exact model, quantization, context length, and concurrency target before comparing machines.

| Measurement | What it prevents |
|---|---|
| Weight residency plus runtime and KV-cache headroom | A model that loads successfully but runs out of memory on a long prompt |
| Prefill throughput and time to first token | Hiding slow prompt processing behind a fast decode number |
| Decode throughput | Treating input and generated-token rates as the same metric |
| Single-user and target-concurrency runs | Ignoring one KV cache per active sequence, batching, and queueing |
| Acceptance tests, tool-call failures, and human corrections | Mistaking a fast response or a patch that compiles for a completed ticket |
| Wall power during the same run | Converting a TDP ceiling into a fictional joules-per-token measurement |
| Purchase, electricity, maintenance, and measured utilization | Comparing a hardware purchase with an hourly rental price as if both had the same capacity and operations cost |

For the exact run sequence and metrics, see [what to measure at five and ten agents](#what-to-measure-at-five-and-ten-agents).

The talks indexed during this page's review show why each field matters. In a Devoxx experiment on a Ryzen AI Max+ 395 running a Q4 Qwen 122B model, the speakers separate prefill from decode, identify memory bandwidth as the decode bottleneck, and show that GPU offload trades capacity for transfer cost ([memory bandwidth at 21:58](https://youtube.com/watch?v=DXEsG3Vo6F4&t=1318s), [GPU offload at 28:46](https://youtube.com/watch?v=DXEsG3Vo6F4&t=1726s), [hardware run at 37:05](https://youtube.com/watch?v=DXEsG3Vo6F4&t=2225s)). A RamaLama demo reports roughly 1,300 input tokens/sec and 60-70 output tokens/sec on the same laptop, two numbers that cannot be collapsed into one "tokens/sec" result ([17:24](https://youtube.com/watch?v=CYxwXobrL28&t=1044s)).

One Framework Desktop presentation reports 80-130 W during use, 25-60 tokens/sec on average with peaks near 80-90, and a machine cost that moved from about €2,400 to €3,000 ([power at 15:57](https://youtube.com/watch?v=RTQdC6IgBzc&t=957s), [cost at 16:20](https://youtube.com/watch?v=RTQdC6IgBzc&t=980s), [throughput at 17:25](https://youtube.com/watch?v=RTQdC6IgBzc&t=1045s)). These are speaker-reported field observations, not controlled cross-hardware benchmarks. Use them to define what to measure on your own workload, not to rank the machines in the table below.

## Route each request by data policy

In a proposed hybrid workflow, a cloud model can prepare a plan from an approved task brief. A self-hosted worker implements and tests the bounded change. A cloud reviewer gets a diff and verification summary only if those payloads are cleared for that provider. When the task requires restricted context throughout, keep planning, implementation, and review within the approved environment.

| Request | Route |
|---|---|
| Restricted or unclassified payload | Use an approved local endpoint. Queue or stop if it is unavailable. |
| Approved cloud payload | Allow the specific provider and model after checking the data policy, processing location and retention. Send the minimum necessary context. |
| Local failure, escalation, or retry | Recheck the new payload and destination. Require an explicit approval path before any transfer to the cloud. |

Apply the policy to the actual outbound payload on every call, including conversation history, tool output, file snippets, and diffs. A previously approved plan does not clear a later tool result. Use separate routes or explicit handoffs first. Test automatic switching separately with blocked and allowed requests, including timeouts and fallback. Keep a record of policy decisions without writing sensitive prompts into gateway logs. Check telemetry, log sinks and networked tools separately from inference. [Data privacy and data flows](../security/data-privacy.md#1-understanding-the-data-flow).

The gateway sends model requests. The coding harness controls tools, edits, and verification. Moving the inference endpoint to a second machine still leaves builds on the original machine if the worker runs there. To test a dedicated execution host, place the worker, workspace and builds on that host and measure them under the same load. For Claude Code, verify protocol and tool behavior with the exact gateway and client combination. [Anthropic's LLM gateway requirements](https://code.claude.com/docs/en/llm-gateway).

## Test the hybrid workflow before buying

[![For each model request, keep restricted or unclassified data on an approved local endpoint, or send only approved context to an allowed cloud provider. Recheck each call and retry. Before buying, establish a cloud baseline on public or synthetic coding tasks, replay on the target hardware under the intended load, and compare accepted tasks, regressions, wall time and cost.](../images/local-vs-cloud-routing-pilot.webp)](../images/local-vs-cloud-routing-pilot.webp)

1. **Establish a cloud baseline.** Use public or synthetic coding tasks with independently checked acceptance tests. Compare a full-cloud reference with a frozen cloud plan executed by each candidate. Keep the starting commit, tool permissions, work limits and review rubric fixed. Have the reviewer assess the patch and test evidence without seeing the executing model where practical.
2. **Screen the exact models.** As of December 30, DeepSeek's `deepseek-flash` API alias serves V4.1-Flash-1214, and Z.ai lists `glm-5.3-flash`. Record the model revision and settings. A hosted result screens task quality. A different checkpoint, quantization or harness needs its own run. [DeepSeek API models](https://api-docs.deepseek.com/quick_start/pricing/), [Z.ai GLM-5.3-Flash](https://docs.z.ai/guides/vlm/glm-5.3-flash).
3. **Replay on the hardware you can use.** Start on the existing machine with a supported local build. Rent the same hardware class if CUDA or memory capacity is the open question. On each shortlisted machine, measure cold and warm runs with the intended context and simultaneous requests, first with inference alone and then with a representative build or CI job.
4. **Compare accepted tasks.** Record completed tickets, regressions, tool failures, human corrections, escalations, wall time and cost per accepted task. Break out queue time, time to first token, and decode speed for each request. Report aggregate output as total generated tokens over elapsed time for the test window. State whether that window includes prefill or queueing. Record peak memory, swap or offload activity and out-of-memory failures. A single-stream decode rate cannot establish service capacity.

A hosted pilot, a rented Spark and a Mac each answer a different question. An API run can eliminate a model on task quality. A Spark run measures its CUDA stack under the rented environment's constraints. A Mac purchase still depends on the exact Metal or MLX runtime, checkpoint, and mixed workload. Keep fixed cloud-plan charges separate from metered API usage, rented idle time, and the cost of running an always-on server. A smaller API bill counts toward payback once it is measured.

---

## Fourteen comparable hardware configurations

Bare GPUs are not comparable to laptops or appliances. The table below only lists complete systems: CPU, memory, GPU, and storage together, sorted by increasing price as of the August 2026 snapshot. The October 2026 DGX Spark repricing moves rows 5 and 10 further up the price scale than their position suggests. For workstation builds around a bare Nvidia GPU (no fixed CPU from the vendor), the CPU column shows one realistic example, not a spec. The first three rows are the entry tier a reader specifically asked for: machines with a GPU (dedicated or unified) capped around 16-32 GB, cheap enough to try local inference without committing to a €4,000+ build.

![Sixteen gigabytes is enough to start: RTX 5060 Ti workstation at about 1,500 euros or Mac mini M6 at 1,049 euros both run gpt-oss-20b comfortably](../images/local-vs-cloud-entry-tier.webp)

| # | Configuration | CPU | System memory | GPU | Storage | Price (Aug 2026) |
|---|---|---|---|---|---|---|
| 1 | Mac mini, Apple M6 | Apple M6, 12 cores (2 super + 4 performance + 6 efficiency) | 16-32 GB unified | Integrated GPU, 12 cores, 170 GB/s bandwidth | 256 GB-2 TB SSD | €1,049 (16 GB/256 GB base) / ≈€1,500 est. at 32 GB max (+$400 BTO) |
| 2 | Workstation, 1x RTX 5060 Ti 16 GB | *Example*: AMD Ryzen 5 7600, 6 cores | 32-64 GB DDR5 (host only) | RTX 5060 Ti, 4,608 CUDA cores, 16 GB GDDR7 dedicated, 448 GB/s | 1-2 TB NVMe | ≈€1,300-1,600 (GPU alone: $429 MSRP, ≈€590-730 street Aug 2026) |
| 3 | Mac mini, Apple M5 Pro | Apple M5 Pro, 15 or 18 cores | 24-64 GB unified | Integrated GPU, 16 or 20 cores, 307 GB/s bandwidth | 512 GB-8 TB SSD | €1,999 (24 GB/512 GB base) / ≈€3,000 est. at 64 GB max (+$1,000 BTO) |
| 4 | AMD Ryzen AI Halo (same chip in Framework Desktop, GMKtec EVO-X2, HP Z2 Mini G1a) | Ryzen AI Max+ 395, Zen 5, 16 cores/32 threads | 128 GB unified LPDDR5x | Radeon 8060S integrated, 40 CU RDNA 3.5, no dedicated VRAM | 2 TB SSD | ≈$3,999 (≈€3,700-4,000) for AMD's platform (May 2026 list price). Framework Desktop 128 GB: launched at $1,999, $3,449 DIY on October 16, 2026, out of stock, storage and OS excluded. GMKtec EVO-X2 128 GB: $3,499.99 (1 TB) or $3,649.99 (2 TB) on its US store, same date (rechecked Oct 21, 2026) |
| 5 | NVIDIA DGX Spark | Grace, 20 Arm cores (10x Cortex-X925 + 10x Cortex-A725) | 128 GB unified LPDDR5x | GB10 Blackwell, 6,144 CUDA cores (48 SM), no dedicated VRAM | 4 TB NVMe (included) | $6,950 on NVIDIA's US Marketplace, observed October 2-6, 2026, out of stock. Launched at $3,999 in October 2025, raised to $4,699 on February 23, 2026. Germany: €6,989 with months-long delivery, €7,349.99 in stock. A 64 GB OEM-only variant starts at $4,999 from October 23, 2026 (rechecked Oct 21, 2026) |
| 6 | MacBook Pro, Apple M5 Pro | Apple M5 Pro, 15 or 18 cores | 48 GB unified | Integrated GPU, 20 cores | 2 TB SSD | ≈€4,500-5,000 |
| 7 | Workstation, 1x RTX 5090 | *Example*: AMD Ryzen 9 9950X, 16 cores | 64-128 GB DDR5 (host only) | RTX 5090, 21,760 CUDA cores, 32 GB GDDR7 dedicated | 2-4 TB NVMe | ≈€5,000-6,000 |
| 8 | MacBook Pro, Apple M5 Max | Apple M5 Max, 18 cores | 128 GB unified | Integrated GPU, 40 cores | 2 TB SSD | ≈€5,500-6,500 |
| 9 | AMD Ryzen AI Max PRO 400 ("Gorgon Halo") | Ryzen AI Max+ PRO 495, Zen 5, 16 cores/32 threads, up to 5.2 GHz | Up to 192 GB unified LPDDR5X-8533, up to 160 GB addressable by the GPU | Radeon 8065S integrated, 40 CU RDNA 3.5 | 2-4 TB (estimated) | Announced by AMD; not shipping as of September 27, 2026 per Petronella, which reports HP ZBook Ultra G3a pricing of $5,999 (128 GB) and $7,449 (192 GB). Listings on October 16, 2026: Framework Desktop 400 (192 GB) $6,799 DIY pre-order shipping in November, Acemagic F9A $6,499, GMKtec EVO-X5 Pro $6,799, Minisforum MS-S1 MAX-P495 $7,399. No independent benchmark of production hardware found (rechecked Oct 21, 2026) |
| 10 | Workstation pair, 2x NVIDIA DGX Spark | 2x Grace, 20 Arm cores each (10x Cortex-X925 + 10x Cortex-A725) | Two separate 128 GB unified LPDDR5x pools | 2x GB10 Blackwell, 12,288 CUDA cores combined (96 SM), no dedicated VRAM, no NVLink | 2x 4 TB NVMe (included) | ≈$13,900, twice the $6,950 October 2026 listing above (≈$9,398 at the February-September $4,699 price). No bundle price checked |
| 11 | Workstation, dual RTX 5090 | *Example*: AMD Threadripper 7960X, 24 cores | 128-256 GB DDR5 (host only) | 2x RTX 5090, 43,520 CUDA cores combined, 64 GB GDDR7 combined, no NVLink | 4 TB NVMe | ≈€8,000-12,000 |
| 12 | Mac Studio, Apple M5 Ultra | Apple M5 Ultra, 30 or 36 cores | 96-512 GB unified, 1.2 TB/s | Integrated GPU, 64 or 80 cores | 1-16 TB SSD | From $5,499 (96 GB); 256 GB from $9,499 (30-core CPU, 1 TB). French base price €6,599 (rechecked Oct 1, 2026). Apple France education prices on Nov 3, 2026, 36-core CPU and 80-core GPU with a 4 TB SSD: €12,851 (256 GB) and €24,236 (512 GB), shipping in 13 to 15 weeks |
| 13 | Workstation, RTX PRO 6000 Blackwell | *Example*: AMD Threadripper PRO 7975WX, 32 cores | 128-256 GB DDR5 ECC (host only) | RTX PRO 6000, 24,064 CUDA cores, 96 GB GDDR7 ECC dedicated | 4 TB NVMe | ≈€16,000-18,000 (the card alone is ≈€14,000) |
| 14 | Workstation, dual RTX PRO 6000 Blackwell | *Example*: AMD Threadripper PRO 7995WX, 96 cores | 256 GB+ DDR5 ECC (host only) | 2x RTX PRO 6000, 48,128 CUDA cores combined, 192 GB GDDR7 combined, no NVLink | 4-8 TB NVMe | ≈€30,000-32,000+ |

Sources: Nvidia RTX 5090 and RTX PRO 6000 Blackwell core counts and VRAM confirmed via [Central Computer](https://www.centralcomputer.com/pny-nvidia-rtx-pro-6000-graphics-card-96gb-gddr6-24-064-cuda-cores-pci-express-5-0-x16-600w-vcnrtxpro6000b-pb.html) and [Schneider Digital](https://shop.schneider-digital.com/en/graphics-cards/nvidia/rtx-pro-blackwell-series/nvidia-rtx-pro-6000-blackwell-workstation-edition-96gb-pcie-5.0-x16) (card price ≈€14,000). RTX 5060 Ti 16 GB specs and MSRP from [VideoCardz](https://videocardz.com/newz/nvidia-announces-geforce-rtx-5060-ti-at-429-16gb-and-379-8gb-299-rtx-5060-launches-next-month), street price range from [BestValueGPU's August 2026 tracker](https://bestvaluegpu.com/history/new-and-used-rtx-5060-ti-16gb-price-history-and-specs/). GB10 specs from [Arm Learning Paths](https://learn.arm.com/learning-paths/laptops-and-desktops/dgx_spark_llamacpp/1_gb10_introduction/) and [NVIDIA DGX Spark](https://www.nvidia.com/en-us/products/workstations/dgx-spark/). Radeon 8060S CU count from [TechPowerUp](https://www.techpowerup.com/342635/amd-readies-ryzen-ai-max-388-8c-16t-and-full-40-cu-radeon-8060s-gpu). Apple M5 Pro/Max chip specs (core counts, memory bandwidth, confirmed 24/48/64 GB tiers) from [Apple's own tech specs page](https://support.apple.com/en-mide/126318). Mac Studio M5 Max and M5 Ultra prices, memory ceilings and bandwidth come from [Apple's August 2026 announcement](https://www.apple.com/newsroom/2026/08/apple-introduces-new-mac-studio-with-m5-max-and-m5-ultra/) and [September 22 availability release](https://www.apple.com/newsroom/2026/09/the-new-mac-mini-and-mac-studio-are-available-today/); the 256 GB configuration prices and the €6,599 French base price come from Apple's store configurator as reported in this revision's research, not re-read line by line. The Mac Studio with M5 Max (from $2,499, up to 128 GB, 614 GB/s) is not a row in this table; see the bandwidth table below. Gorgon Halo specs from [AMD's Ryzen AI Max+ PRO 495 page](https://www.amd.com/en/products/processors/laptop/ryzen-pro/ai-max-pro-400-series/amd-ryzen-ai-max-plus-pro-495.html); availability and HP pricing from [Petronella Technology Group, September 27, 2026](https://petronellatech.com/blog/dgx-spark-vs-strix-halo-vs-gorgon-halo-local-llm-benchmarks/). Framework Desktop launch pricing from [BotMonster's Strix Halo review](https://botmonster.com/hardware/amd-strix-halo-mini-pcs-ryzen-ai-max-395-homelab/). Mac mini M6 and M5 Pro were announced August 25, 2026 (shipping September 22, 2026): chip specs and memory tiers from [9to5Mac's launch coverage](https://9to5mac.com/2026/08/25/apple-announces-new-mac-mini-heres-everything-new/), French base pricing from [MacGeneration](https://www.macg.co/mac/2026/08/de-700-eu-1-050-eu-en-moins-de-deux-ans-le-tarif-du-mac-mini-nen-finit-plus-de-bouger-310595), USD BTO memory upgrade pricing (the basis for the EUR "est." figures above, since Apple's French config-by-config EUR pricing wasn't independently reachable) from [Daring Fireball's configuration breakdown](https://daringfireball.net/2026/08/configurations_and_pricing_for_new_mac_minis_and_mac_studios). DGX Spark price history, rechecked October 21, 2026: the February change comes from NVIDIA's "2/23/2026 Price Change Announcement", which moved the Founders Edition MSRP from $3,999 to $4,699 "due to worldwide constraints in memory supply", quoted on [NVIDIA's developer forum](https://forums.developer.nvidia.com/t/september-2026-availability-of-gb10s/382068?page=2). The $6,950 Marketplace listing for the same 128 GB/4 TB configuration was reported by forum users on October 2-5 ([page 9](https://forums.developer.nvidia.com/t/september-2026-availability-of-gb10s/382068?page=9)) and by [AI Compute Scout's Marketplace audit](https://aicomputescout.com/articles/nvidia-dgx-spark-who-is-it-for/) ($4,699 on September 11, no price on September 29, $6,950 out of stock on October 4 and 6); no NVIDIA statement of the reason was found. German offers from [billiger.de, October 2026](https://www.billiger.de/products/5414860266-nvidia-dgx-spark-gb10-founders-edition-blackwell-tensor-core-128-gb-ram-4-tb-ssd-dgx-os-ubuntu-linux). The 64 GB option, "available exclusively through participating OEM partners", is listed on [NVIDIA's DGX Spark page](https://www.nvidia.com/en-us/products/workstations/dgx-spark/) with the same 273 GB/s and ConnectX-7; its $4,999 starting price comes from [Tom's Hardware](https://www.tomshardware.com/pc-components/gpus/nvidia-introduces-64gb-dgx-spark-to-throw-local-ai-fans-a-lifeline-amid-the-rampocalypse-new-gb10-config-starts-at-usd4999-for-those-who-can-work-with-less) and the October 23 date from AI Compute Scout. Framework, GMKtec and Ryzen AI Max+ PRO 495 listings come from [S5 Labs' buying guide, updated October 16, 2026](https://s5labs.io/resources/local-llm-machines/), a dated US storefront snapshot before tax.

---

## French hardware prices on December 30, 2026

These are indicative French hardware purchase prices excluding VAT. They use standard pricing before any education or negotiated discount and exclude networking, electricity, maintenance and cloud charges. The configurations that combine machines sum their individual prices before rounding.

| Configuration | Price excl. VAT | Rounded |
|---|---:|---:|
| Mac Studio M5 Max, 18-core CPU, 40-core GPU, 128 GB, 1 TB SSD | €5,157.50 | €5,158 |
| 1 NVIDIA DGX Spark Founders Edition, GB10, 128 GB, 4 TB SSD | €6,241.63 | €6,242 |
| M5 Max above + 1 Spark | €11,399.13 | €11,399 |
| Mac Studio M5 Ultra, 36-core CPU, 80-core GPU, 256 GB, 4 TB SSD | €11,732.50 | €11,733 |
| 2 Sparks | €12,483.26 | €12,483 |
| M5 Max above + 2 Sparks | €17,640.76 | €17,641 |
| Mac Studio M5 Ultra, 36-core CPU, 80-core GPU, 512 GB, 1 TB SSD | €20,899.17 | €20,899 |
| Mac Studio M5 Ultra, 36-core CPU, 80-core GPU, 512 GB, 4 TB SSD | €22,274.17 | €22,274 |
| 4 Sparks | €24,966.52 | €24,967 |

The standard [Apple France configurator](https://www.apple.com/fr/shop/buy-mac/mac-studio) prices, including VAT, are €6,189 for the M5 Max (€3,659 + €2,200 memory + €330 storage), €14,079 for the 256 GB M5 Ultra (€8,029 + €4,400 memory + €1,650 storage), and €25,079 for the 512 GB M5 Ultra (€8,029 + €17,050 memory). Divide by 1.20 to remove [French standard-rate VAT](https://www.economie.gouv.fr/particuliers/impots-et-fiscalite/gerer-mes-autres-impots-et-taxes/tva-quels-sont-les-taux-de-votre-quotidien). The [LDLC Pro listings for the M5 Max](https://www.ldlc.pro/fiche/PB00761717.html), [M5 Ultra 256 GB / 4 TB](https://www.ldlc.pro/fiche/PB00767173.html) and [DGX Spark Founders Edition](https://www.ldlc.pro/fiche/PB00770100.html) show their prices excluding VAT directly. [Materiel.net lists the same 256 GB / 4 TB part number](https://www.materiel.net/produit/202612060003.html) at €14,079 including VAT. Use the [Apple specifications](https://support.apple.com/fr-fr/128107) for chip and memory options. [LDLC Pro lists the 512 GB / 4 TB variant](https://www.ldlc.pro/fiche/PB00762636.html) at €22,274.17 excluding VAT (€26,729 including VAT). Vendor listings can change after the snapshot.

At the same 256 GB memory and 36-core CPU / 80-core GPU tier, [LDLC Pro lists the 1 TB version](https://www.ldlc.pro/fiche/PB00760889.html) at €10,357.50 excluding VAT. The 4 TB version costs €1,375 more. See the [five- to ten-session comparison](#local-and-cloud-costs-at-five-to-ten-sessions) for its cost including estimated electricity.

Multiple Sparks provide a separate 128 GB memory pool per node. A workload that exceeds one node's capacity needs a runtime that can split it across nodes and a network that can sustain the traffic. The table prices the devices, including configurations that could also run as independent workers.

---

## Local and cloud costs at five to ten sessions

**France, December 30, 2026, excluding VAT.** To cover the 256 GB / 4 TB Mac Studio and estimated electricity over 36 months, the API bill would need to drop by **€334.82 per month** for equivalent work. Test task quality and capacity at five to ten concurrent coding sessions before counting any savings.

[![France, December 30, 2026, excluding VAT. Purchase cost, monthly cost over 36 months including estimated electricity, and payback at €1,000 a month of actual API savings: DGX Spark €6,241.63, €181.75 and 6.29 months. Mac Studio M5 Ultra 256 GB with 4 TB SSD €11,732.50, €334.82 and 11.84 months. RTX PRO 6000 Max-Q system from €27,800, €792.15 and 28.37 months at that price. Scaleway estimate for five to ten active sessions €2,119 to €7,112 per month. The first two tables below give exact amounts and assumptions for these examples.](../images/local-vs-cloud-comparatif-pro-2026-12-30-en.webp)](../images/local-vs-cloud-comparatif-pro-2026-12-30-en.webp)

*December 30 cost illustration for one Spark, the 256 GB Mac Studio, one RTX workstation and two Scaleway models. Cloud amounts are rounded to the nearest euro.* [Infographie en français, 30 décembre 2026](../images/local-vs-cloud-comparatif-pro-2026-12-30-fr.webp). The [expanded hardware table](#deepseek-flash-1214-throughput) covers the additional configurations and published throughput.

| Local option | Purchase excl. VAT | Hardware ÷ 36 | Estimated electricity per month | 36-month cost per month | Payback if €1,000/month of API spend is avoided |
|---|---:|---:|---:|---:|---:|
| NVIDIA DGX Spark Founders Edition, GB10, 128 GB, 4 TB SSD | €6,241.63 | €173.38 | €8.37 | €181.75 | 6.29 months |
| Mac Studio M5 Ultra, 36-core CPU, 80-core GPU, 256 GB, 4 TB SSD | €11,732.50 | €325.90 | €8.91 | €334.82 | 11.84 months |
| Workstation with one RTX PRO 6000 Blackwell Max-Q (96 GB VRAM), 128 GB ECC RAM | From €27,800 | ≥ €772.22 | €19.93 | ≥ €792.15 | ≥ 28.37 months |

The December comparison prices the [DGX Spark Founders Edition from LDLC Pro](https://www.ldlc.pro/fiche/PB00770100.html) because the [Dell Pro Max with GB10](https://www.dell.com/fr-fr/shop/workstation/spd/dellpromaxwithgb10fcm1253) from the October comparison is unavailable. The Mac uses the [standard French price detailed above](#french-hardware-prices-on-december-30-2026). [Happy Mining lists the single-GPU workstation from €27,800 excluding VAT](https://happymining.fr/products/station-ia-threadripper-rtx-pro-6000), subject to a quote.

Monthly cost is purchase price divided by 36 plus estimated electricity. The calculation uses 176 active and 544 idle hours a month at €0.1624/kWh excluding VAT. The assumed active and idle draws are 200/30 W for the Spark, 250/20 W for the Mac and 450/80 W for the workstation. The payback in months is purchase price divided by the monthly API savings after subtracting electricity. This only works when that balance is positive. Calculations use unrounded inputs and exclude networking, maintenance, financing and resale. Count savings when the bill drops.

| Scaleway model | €/M input tokens | €/M output tokens | 5 sessions per month | 10 sessions per month |
|---|---:|---:|---:|---:|
| gpt-oss-120b | €0.15 | €0.60 | €2,119.39 | €4,238.78 |
| Qwen3.6-35B-A3B | €0.25 | €1.50 | €3,556.08 | €7,112.16 |

The cloud simulation uses [Scaleway's published rates](https://www.scaleway.com/fr/tarifs/model-as-a-service/) excluding VAT. Each session sends 4,400 input tokens and receives 15 output tokens per second for 176 hours per month. Multiply each rate per million tokens by its corresponding token total and add the two charges. The model assumes full input pricing without a cache discount. These simulated bills describe a different scenario from the €1,000 in actually avoided charges used for payback. Use the [pre-purchase pilot](#test-the-hybrid-workflow-before-buying) to measure task quality, concurrency and any savings for your workload.

### DeepSeek Flash 1214 throughput

The prices below are December 30, 2026 B2B listings excluding VAT, education discounts, and networking. The purchase price divided by 36 covers hardware only. The aggregate column gives the total for each author's test at the stated concurrency. The per-stream column gives the figure published for that run, where available. Dividing the aggregate by the number of active streams gives the arithmetic average in the next column. This calculation gives neither the slowest stream nor a measured per-stream rate. The vendor listings price the configurations for sale. The benchmark links describe the rigs actually tested.

| Hardware | Purchase excl. VAT | Hardware ÷ 36 per month | Reported aggregate | Reported per stream (tok/s) | Aggregate ÷ streams (tok/s) | Sources |
|---|---:|---:|---:|---:|---:|---|
| 1 NVIDIA DGX Spark Founders Edition, 128 GB, 4 TB SSD | €6,241.63 | €173.38 | 59.8 tok/s at 4 streams | 16.2 | 15.0 | [LDLC Pro price](https://www.ldlc.pro/fiche/PB00770100.html), [MiaAI-Lab run](https://github.com/MiaAI-Lab/DeepSeek-V4.1-Flash-1214-One-DGX-Spark#performance-1-dgx-spark--official-sparkdash) |
| 2 DGX Sparks, same configuration per node | €12,483.26 | €346.76 | 129.6 tok/s at 4 streams | 35.6 | 32.4 | [LDLC Pro unit price](https://www.ldlc.pro/fiche/PB00770100.html), [MiaAI-Lab run](https://github.com/MiaAI-Lab/DeepSeek-V4.1-Flash-1214-2x-DGX-Sparks#performance) |
| 4 DGX Sparks, same configuration per node | €24,966.52 | €693.51 | 252.1 tok/s at 8 streams | 32.9 | 31.5 | [LDLC Pro unit price](https://www.ldlc.pro/fiche/PB00770100.html), [MiaAI-Lab run](https://github.com/MiaAI-Lab/DeepSeek-V4.1-Flash-1214-4x-DGX-Sparks#performance) |
| Mac Studio M5 Ultra, 36-core CPU, 80-core GPU, 256 GB, 4 TB SSD | €11,732.50 | €325.90 | 132.8 tok/s at 8 streams | Not reported | 16.6 | [LDLC Pro price](https://www.ldlc.pro/fiche/PB00767173.html), [BotDev model card](https://huggingface.co/botdevhq/DeepSeek-V4.1-Flash-1214-MLX-256GB-v4) |
| Mac Studio M5 Ultra, 36-core CPU, 80-core GPU, 512 GB, 4 TB SSD | €22,274.17 | €618.73 | 156.0 tok/s at 8 streams | Not reported | 19.5 | [LDLC Pro price](https://www.ldlc.pro/fiche/PB00762636.html), [BotDev model card](https://huggingface.co/botdevhq/DeepSeek-V4.1-Flash-1214-MLX-Lossless) |
| TRX50 workstation, 2 RTX PRO 6000 Blackwell Max-Q (96 GB each), 512 GB ECC, 2 TB SSD | €52,652.00 | €1,462.56 | 327.2 tok/s at 16 streams | Not reported | 20.5 | [IBFusion price](https://ibfusion.com/fr/9970x-trx50-512gb-ecc-2x-rtx-pro-6000-blackwell-96gb-vram-192gb/), [Ombori run](https://github.com/ombori/deepseek-v4.1-flash-1214-rust-blackwell) |
| WRX90 workstation, 4 RTX PRO 6000 Blackwell Max-Q (96 GB each), 512 GB ECC, 1 TB SSD | €88,021.00 | €2,445.03 | 1,264–1,433 tok/s at 16 streams (end-to-end) | 88–90 (decode) | 79.0–89.6 | [IBFusion price](https://ibfusion.com/de/threadripper-pro-9955wx-wrx90-512gb-ecc-4x-rtx-pro-6000-blackwell-max-q-96gb/), [Ombori run](https://github.com/ombori/deepseek-v4.1-flash-1214-rust-blackwell) |

**Check the 256 GB Mac before ordering.** The [LDLC Pro listing](https://www.ldlc.pro/fiche/PB00767173.html) shows `MHL74ZD/A-CPU36-GPU80-256GB-4TB` (36-core CPU, 80-core GPU), while its subtitle lists a 30-core CPU and 64-core GPU. Confirm the full part number and core counts on the quote.

- **DGX Spark.** MiaAI-Lab used EXL3 on one and two nodes and the FP8/MXFP4 checkpoint on four. The reported aggregate figures come from prose runs. The two-node run used dual-rail 200 GbE RoCEv2, and the four-node run used a 200G ConnectX-7 RoCE switch. Budget the required network separately. In a separate two-Spark test with six active multi-turn chats starting at 16K–96K tokens, MiaAI-Lab reports 12–13 tok/s per stream while all six generate and a p95 time to first token of 9.1–9.9 s.
- **Mac Studio.** BotDev used `mlx-serve`, with a requantized build on 256 GB and a lossless conversion of the upstream weights on 512 GB. The cited eight-stream results are published as totals. The 512 GB price here includes a 4 TB SSD. The 1 TB option above is €20,899.17 excluding VAT.
- **RTX workstations.** Ombori's native Rust engine reports the cited totals at 16 active requests. The two-GPU run stages part of the model from host RAM. The four-GPU result uses speculative decoding. Ombori labels the aggregate end-to-end throughput and the per-request figure decode throughput. The table gives no result at eight streams or at a one-million-token context. The IBFusion listings are for complete systems with 512 GB ECC and price a different build from the single-GPU example in the infographic.

The authors report these figures on different engines, checkpoints, prompt mixes, and sampling settings. This guide did not reproduce them. Four, eight, and sixteen active inference streams do not establish capacity for five to ten coding agents. Replay your coding tasks at the target load and compare time to first token, per-stream decode, task acceptance, and the cost per accepted task.

Two other prices help when requesting a French quote. [Happy Mining](https://happymining.fr/products/station-ia-threadripper-rtx-pro-6000) starts at €42,800 excluding VAT for two cards with 128 GB ECC, below Ombori's recommended 256 GiB of host RAM. Its four-card configuration is quote-only. [Infomax](https://infomaxparis.com/fr/pc-professionnel/33700-pc-ai-station-quad-rtx-6000-blackwell.html) lists a four-card base at €89,695 including VAT and a €11,399 upgrade to 256 GB ECC. Dividing the €101,094 configured price by 1.20 gives €84,245 excluding VAT.

Other listings checked on December 31, 2026:

- [Aetherix](https://aetherix.com/product/nvidia-dgx-spark-hpc-developer-kit/) lists four 128 GB / 4 TB Sparks and four QSFP cables at €30,240 excluding VAT. It describes a direct ring. The four-Spark benchmark above used a RoCE switch. Test the ring configuration before using that result to size it.
- [Ordiavenir](https://ordiavenir.com/products/4x-rtx-pro-6000-blackwell-96gb-max-q-threadripper-pro-9995wx-96-core-512gb-ddr5-32tb-gen-5-nvme-custom-high-end-workstation-pc-for-ai-llm-ml) lists an MBPC workstation with four RTX PRO 6000 Max-Q GPUs, a Threadripper PRO 9995WX, 512 GB ECC and 32 TB advertised storage for €62,471.47. The listing gives no clear VAT basis and mentions both a one-year and a three-year warranty. Get those terms and the configuration confirmed on a quote.

### Monthly savings needed for the expanded shortlist

The 36-month threshold is the monthly reduction in API spending needed to cover the purchase and the electricity included in the estimate. The payback column uses a fictional €1,000 per month of API savings. For example, an API bill that falls from €1,300 to €300 saves €1,000. Keep any unchanged subscriptions outside that figure, even if they had covered some of the work.

| Local option | Purchase excl. VAT | Estimated electricity per month | Monthly savings needed for 36 months | Payback if €1,000/month is avoided |
|---|---:|---:|---:|---:|
| 1 DGX Spark | €6,241.63 | €8.37 | €181.75 | 6.29 months |
| 2 DGX Sparks | €12,483.26 | €16.73 | €363.49 | 12.70 months |
| 4 DGX Sparks | €24,966.52 | €33.47 | €726.98 | 25.83 months |
| M5 Ultra 256 GB / 4 TB | €11,732.50 | €8.91 | €334.82 | 11.84 months |
| M5 Ultra 512 GB / 4 TB | €22,274.17 | €8.91 | €627.64 | 22.47 months |
| M5 Ultra 256 GB / 4 TB + 4 DGX Sparks | €36,699.02 | €42.38 | €1,061.80 | 38.32 months |
| 2 RTX PRO 6000 Max-Q workstation | €52,652.00 | Unmeasured | €1,462.56 before electricity | At least 52.65 months |
| 4 RTX PRO 6000 Max-Q workstation | €88,021.00 | Unmeasured | €2,445.03 before electricity | At least 88.02 months |

For the Spark groups, multiply the single-node electricity estimate by the number of nodes. Both Macs use the same illustrative 250 W active and 20 W idle draw. The Mac plus four Sparks costs €1,019.42 per month for hardware alone. It misses the 36-month target in the €1,000 savings scenario even before networking and maintenance. The two multi-GPU stations exceed the same target on hardware alone. Their quoted payback bounds assume zero electricity for the calculation. Measure each complete system at the wall and recompute using actual invoices and any subscriptions you retain.

---

## Recent local coding tests

These third-party results cover different parts of a coding workflow. An output-throughput test measures the server. An end-to-end run measures the model, quantization, engine, harness and workload together.

| Test | Published result | What the test covers |
|---|---|---|
| MacBook Pro M5 Max 128 GB, Qwen4-35B-A3B ([Fits In Memory, Dec 23](https://www.youtube.com/watch?v=9q1TsloLdEA&t=197s)) | With Hermes Agent and llama.cpp, IQ4_XS passed **8/8** multi-file projects under hidden tests, against **4/8** at 1 bit and **6/8** at Q8. On the hardest project, Hermes took nearly **19 min** and Claude Code just over **2 min**. | The author reports one attempt per project, a 65,536-token window and a 30-minute cap. The cloud comparison changes the harness and model together. |
| Mac Studio M5 Ultra 512 GB, DeepSeek and GLM ([l8w8, Dec 4](https://github.com/l8w8/videos/blob/main/2026/003-m5-ultra-coding-agents-512k/README.md)) | At **512K starting tokens**, DeepSeek V4.1 Flash with oMLX scored **8/8** clean solves with an **8 min 30 s** median. GLM 5.3 Flash with llama.cpp scored **6/8** with a **21 min 51 s** median. Cold time to first token was **5 min 56 s** and **19 min 52 s** respectively. Cached follow-ups started in **7.5 s** and **9.6 s**. | Eight frozen Pi tasks plus separate controlled timing runs, with [per-turn CSVs](https://github.com/l8w8/videos/blob/main/2026/003-m5-ultra-coding-agents-512k/evidence/long-context-turns.csv). The DeepSeek checkpoint predates 1214. Each model used its own quantization and engine. |
| ASUS Ascent GX10, GB10 128 GB ([DG1001, four-task series](https://github.com/DG1001/local-agentic-coding-128gb/blob/main/docs/benchmark.md#results-in-detail)) | DeepSeek V4-Flash, Laguna and Qwen3.6-27B each passed **86/86 hidden checks** across four tasks. The reported task times vary substantially. | The checks are grouped within four coding tasks, and the reported setups use different harnesses and engines. The repo publishes the tasks, hidden-test fixtures and run procedure. |
| One DGX Spark, Qwen4-35B-A3B ([GPUwerk, Dec 6](https://gpuwerk.com/blog/qwen4-35b-a3b-dgx-spark/)) | **64.4 tok/s** for one stream with llama.cpp Q4_K_M and MTP. With vLLM FP8 and MTP, **38.2 tok/s** for one stream and **261.8 tok/s aggregate** at 32 requests. | GPUwerk measured on its own hardware and publishes raw logs. The runs used 12 prompts and 512 output tokens per request. The engine and weight format both change, and the workload measures serving throughput. |
| Two DGX Sparks, Qwen4-35B-A3B ([evanwtf, Dec 23 run log](https://github.com/evanwtf/local-llm/commit/40dadac3a0de99efb7d8a797ad2e1c4aaf4902f6)) | **12/14** passes with Tesserax and OpenCode, with two timeouts. The run exceeded the benchmark's time cutoff. | The result applies to that build and task suite. The cutoff comparison used a historical run under a different OpenCode version. |
| RTX PRO 6000 Workstation and RTX 5090, DeepSeek V4.1 Flash 1214 ([NInfer, Dec 23–24](https://iamwavecut.github.io/ninfer-all/docs/performance-deepseek-inkling.html#deepseek-v41-flash-1214-by-card)) | At a **63,986-token** prompt, with DSpark and experts in host RAM, the workstation card reported **128.7 tok/s** and **14.7 s** to first token. The 5090 reported **81.4 tok/s** and **16.5 s**. | IQ1_M, one request at a time, thinking off and one run per row on different host CPUs. The workstation card is the 600 W edition. |

### What to measure at five and ten agents

On the 512 GB Mac Studio, l8w8's two staggered DeepSeek agents completed both tasks in **5 min 9 s**, against **5 min 31 s** sequentially. The separate three- and four-agent groups solved **2/3** and **3/4** tasks, while their sequential reference runs solved every task. For five and ten agents, the open question is how many tasks each setup can complete to the same acceptance standard within the latency budget. [Parallel runs and controls](https://github.com/l8w8/videos/blob/main/2026/003-m5-ultra-coding-agents-512k/README.md#original-context-model-harness-effort-and-concurrency-results).

1. Freeze the task set, hidden acceptance tests, harness, model, quantization, engine build, context policy and per-task time limit. Start at one agent, then repeat at **five and ten** with separate worktrees. Run both synchronized starts and staggered arrivals. Keep the same background builds and tests when comparing a combined host with a separate inference server.
2. Run cold-cache and warm-cache batches with the same prompt lengths and output limits. Record the number of active decode streams, queue time, cache reuse, prefill, time to first token, and decode rate for each stream and in aggregate. Report median and p95 latency with sample counts. Keep individual timings when the sample is too small for a useful p95.
3. Count clean solves, timeouts, tool failures, human corrections and accepted tickets per hour. Log peak RAM or VRAM, swap or offload, and wall power during the same run. Set a minimum clean-solve rate and maximum task latency before running the comparison. Keep failed attempts in the denominator.

---

## Memory bandwidth, prefill and ECC

If you already have a MacBook Pro M5 Max with 128 GB, use it to qualify the models that fit before buying a dedicated host. A Mac Studio M5 Max can provide separate capacity for the worker and builds, with up to the same 128 GB memory tier. Apple lists M5 Ultra at 96 GB, with 256 GB and 512 GB options on the 36-core CPU and 80-core GPU configuration. Compare the 96 GB tier against the actual memory budget before buying it for bandwidth. [MacBook Pro specifications](https://support.apple.com/en-mide/126318), [Mac Studio specifications](https://www.apple.com/mac-studio/specs/), checked December 30, 2026.

Two Spark nodes can serve separate workloads, each within its own memory. To serve one larger checkpoint across them, use a runtime that explicitly partitions the model across nodes and measure the resulting communication cost and per-node memory. NVIDIA documents a high-speed ConnectX-7 path, with 128 GB and 273 GB/s per node. A single Spark rental establishes neither two-node capacity nor Mac throughput. [NVIDIA hardware](https://docs.nvidia.com/dgx/dgx-spark/hardware.html), [distributed workloads](https://build.nvidia.com/spark/connect-multiple-sparks).

Memory capacity decides which model loads. Memory bandwidth sets the ceiling on decode speed, because a dense model reads roughly its whole weight file for every generated token. Prefill, the reading of the prompt, depends more on compute. A coding agent sends long prompts on every turn, so both numbers matter.

| Machine | Unified memory | Memory bandwidth | ECC | Source and status |
|---|---|---|---|---|
| Mac mini M6 | 16-32 GB | 170 GB/s | Not advertised | Apple, August 2026 |
| Mac mini / MacBook Pro M5 Pro | 24-64 GB | 307 GB/s | Not advertised | Apple tech specs |
| AMD Ryzen AI Max+ 395 (Strix Halo) | Up to 128 GB | 256 GB/s theoretical, 234-235 GB/s measured on one laptop | No: LPDDR5X at these speeds is not configured with ECC per a Strix Halo review | AMD spec; Petronella measurement, Sept 27, 2026 |
| NVIDIA DGX Spark (GB10) | 128 GB, or 64 GB on OEM-only systems from October 23, 2026 | 273 GB/s rated for both, 258.8 GB/s measured on 128 GB | No (TechPowerUp's GB10 entry lists ECC as unsupported; page not re-read, it returned 403) | NVIDIA spec; Petronella measurement |
| NVIDIA RTX Spark laptops (N1X) | Up to 128 GB; on Windows a fixed GPU/CPU split, 62.5 GB GPU-usable on a 128 GB unit set to 64/64 | ≈300 GB/s, computed from 256-bit LPDDR5X-9400 | Not advertised | Memory configuration from StorageReview, Oct 16, 2026 |
| AMD Ryzen AI Max+ PRO 495 (Gorgon Halo) | Up to 192 GB | ≈273 GB/s, computed from 256-bit LPDDR5X-8533 | Not advertised | AMD spec page; not shipping yet |
| Mac Studio M5 Max | Up to 128 GB | 614 GB/s | Not advertised | Apple newsroom, August 2026 |
| Mac Studio M5 Ultra | Up to 512 GB (orderable on Apple France on Nov 3, 2026, shipping in 13 to 15 weeks) | 1.2 TB/s | Not advertised | Apple newsroom, August 2026; Apple France education store, November 3, 2026 |
| RTX PRO 6000 Blackwell | 96 GB dedicated GDDR7 | Card spec, not unified memory | Yes, ECC GDDR7 | NVIDIA |

**Bandwidth predicts the decode ceiling for dense models.** A one-machine benchmark of dense Qwen3.8-27B on a DGX Spark (ASUS GX10) measured FP8 weights (29 GB) at 7.8 tok/s against about 23 tok/s at Q4_K_M (19.6 GB): the larger file reads more bytes per token, so it decodes slower despite newer tensor-core formats. The same repo reports 8-16 tok/s for that dense model through llama.cpp and 24 tok/s for everyday chat through vLLM with NVFP4 and prefix caching, measured September 5-8, 2026. Source: [HAOyezi/qwen38-27b-dgx-spark-benchmarks](https://github.com/HAOyezi/qwen38-27b-dgx-spark-benchmarks), one author, one machine.

**Prefill is where GB10 pulls ahead of Strix Halo.** With the same llama.cpp build and model files, Petronella measured Qwen3.6-35B-A3B prompt processing at 2,323 vs 1,313 tok/s with an empty context, 2,165 vs 1,028 at 8K, and 1,907 vs 638 at 32K, DGX Spark vs a Strix Halo laptop (HP ZBook Ultra G1a). Decode, measured through Ollama 0.34.0, was closer: 74.5 vs 54.4 tok/s on the MoE model and 12.6 vs 11.4 tok/s on dense Qwen3.6-27B. Source: [Petronella Technology Group, September 27, 2026](https://petronellatech.com/blog/dgx-spark-vs-strix-halo-vs-gorgon-halo-local-llm-benchmarks/). The cost of slow prefill is concrete for coding agents: on a GMKtec EVO-X2 (Ryzen AI Max+ 395, Windows, llama.cpp Vulkan), a cold OpenCode request carrying about 13,264 prompt tokens and 41 tool definitions took about 154.5 seconds to read, while cached follow-up turns processed new prompt portions above 200 tok/s and sustained generation stayed at 16.45 tok/s at 128K context. Source: [erstmalreden/qwen3.8-27b-ryzen-ai-max-395-benchmarks](https://github.com/erstmalreden/qwen3.8-27b-ryzen-ai-max-395-benchmarks), tested August 15, 2026, one machine.

**Context depth costs throughput even on GB10.** llama.cpp's own DGX Spark run (`llama-bench`, build `11fb327bf (7941)`, February 5, 2026) shows gpt-oss-120b MXFP4 falling from 2,443.91 to 1,567.08 tok/s on a 2,048-token prompt and from 58.72 to 42.76 tok/s decode as the prior context grows from 0 to 32,768 tokens. A coding agent several turns into a session works at the deep end of that table, not at the empty-context figure most spec sheets quote. Source: [`benches/dgx-spark/dgx-spark.md`](https://github.com/ggml-org/llama.cpp/blob/master/benches/dgx-spark/dgx-spark.md), February 2026, kept here as a baseline outside this page's snapshot window.

**M5 Ultra at coding-agent prompt length.** One author ran gpt-oss-120b (`mlx-community/gpt-oss-120b-mxfp4-bf16`, ≈65 GB) through `mlx_lm.server` on a Mac Studio M5 Ultra 256 GB and an M3 Ultra 96 GB, three measured runs per case with a unique nonce per prompt so prefix caching could not hide prefill. On a ≈24,400-token prompt, the M5 Ultra reached ≈3,955 tok/s prefill, 6.17 s time to first token and 76 tok/s decode, against ≈1,101 tok/s, 22.17 s and 55 tok/s on the M3 Ultra. The two servers did not use identical flags (prompt cache and decode concurrency on the M5 Ultra only), the MLX version is not stated, and power was not measured. Source: [Elite Test Engineering, September 29, 2026](https://elitetestengineering.substack.com/p/gpt-oss-120b-on-two-generations-of). No comparable long-prompt run on a DGX Spark or Strix Halo with the same model and runtime was found, so this result does not rank the M5 Ultra against them.

**RTX Spark laptops: 128 GB on the box, about half for the GPU on Windows.** NVIDIA's N1X laptops went on sale October 16, 2026, with launch coverage giving a starting price of $2,599 (S5 Labs). StorageReview's review of the HP OmniBook Ultra 16 found that Windows uses a fixed split set in the NVIDIA app: the 128 GB unit exposed 62.5 GB to the GPU at 64/64. HP priced the tested configurations at $3,199.99 (32 GB, 1 TB), $4,999.99 (64 GB, 2 TB) and $6,229.99 (128 GB, 2 TB, HP.com on October 14). In a Codex CLI coding-agent test through Ollama at 64K context, Qwen3.6-35B-A3B generated 89.5 tok/s with a 72.0 s median wall time and three successes out of three, and gpt-oss:20b generated 58.0 tok/s. The review does not state quantization or Ollama version, reports no separate prefill for these runs, and measured no power draw. Source: [StorageReview, October 16, 2026](https://www.storagereview.com/review/hp-omnibook-ultra-16-review-rtx-spark-n1x).

**ECC is the gap none of the unified-memory boxes closes.** None of the Mac, GB10 or Strix Halo systems above is sold with ECC unified memory. A silent bit flip matters little for one developer's chat session and more for a shared service whose output feeds code review, builds or data pipelines. ECC means professional cards (RTX PRO 6000 class) or server platforms.

**CUDA is a separate decision.** If the work includes fine-tuning, CUDA-only tooling, or deploying the same model to NVIDIA servers later, the DGX Spark or an NVIDIA workstation keeps one software stack end to end. For inference only, MLX on Apple Silicon and llama.cpp Vulkan or ROCm on AMD are workable, with the runtime caveats in the [MLX section](#coding-agent-setup-apple-silicon-with-mlx).

---

## What actually fits: Named models

Sorting `llmfit`'s database by raw parameter count surfaces obscure or roleplay-oriented fine-tunes that happen to fit in memory, not the flagship models most people actually want to run. Querying `llmfit info` against each lab's own official repo (not a third-party quant mirror) gives a cleaner starting point, but `llmfit`'s HuggingFace scrape has its own data-quality gaps (see the Kimi K3 row below, where it was off by roughly 2x). Every parameter count and MoE expert count in this table was cross-checked a second time against each lab's own model card, GitHub repo, or official announcement, not `llmfit` alone.

This table uses the current generation as of August 2026, not the mid-2024/2025 models (Llama 3.x, Qwen2.5, Mixtral, original DeepSeek-V3) that dated an earlier version of this page.

**October 6 addition: Mistral Large 4 is not yet a verified fit row.** Its [model documentation](https://docs.mistral.ai/models/mistral-large-4-0) lists a 1.05T-parameter MoE with 52B active parameters. Mistral's [Hugging Face release page](https://huggingface.co/mistralai/Mistral-Large-4.0-1T05-A52B) clarifies the launch's 49B figure: 49B active per token, 52B including embeddings and output layers. Neither is the memory needed to store all experts. At 1.05T parameters, a simple four-bit weight calculation gives **525 GB** before quantization metadata, runtime allocations, and KV cache. That arithmetic is not a released checkpoint size or a hardware-fit result. Weights are announced for later in October; the license, usable quantizations, serving compatibility, and measured performance remain unverified. Keep Large 4 out of the hardware-fit recommendations until those can be checked. See the [source evaluation](../../docs/resource-evaluations/mistral-large-4.md#specifications-and-availability).

In the table, "MoE" means mixture of experts. The MoE layers of such a model hold several feed-forward blocks called experts, and a router sends each token to a few of them (top-k) ([Mixtral](https://arxiv.org/html/2401.04088), [Switch Transformers](https://ar5iv.labs.arxiv.org/html/2101.03961)). Only the selected experts compute, so compute per token tracks the "active" parameter count (decode speed also depends on memory bandwidth), but every expert must stay in memory, so memory tracks the "total" parameter count.

[![Memory counts every expert, compute counts two: a token goes through a router to Expert 3 and Expert 6 out of eight experts, then to a weighted sum and the next layer. All eight experts are stored in memory; two are computed for this token, as in Mixtral's 2 of 8 routing at each layer.](../images/model-axes/moe-memory-compute-en-gemini.webp)](../images/model-axes/moe-memory-compute-en-gemini.webp)

*Mixtral example: size the machine for the total parameters, expect compute per token to follow the active ones. Open the image for full size. [Image provenance](../images/model-axes/README.md).*

| Hardware memory budget | Model that fits | Architecture | Estimated weight residency at the stated precision or quantization |
|---|---|---|---|
| 16 GB VRAM (RTX 5060 Ti) or 16-32 GB unified (Mac mini M6) | **`openai/gpt-oss-20b`** (Aug 2025, Apache 2.0) fits with headroom; `Qwen/Qwen3.8-27B` only reaches this tier at a heavier quant (Q3_K_M), marginal at 99% memory utilization | MoE, 21B total, 3.6B active (4/32 experts) | 11.0 GB for gpt-oss-20b, 15.84 GB for Qwen3.8-27B at Q3_K_M |
| 32 GB VRAM (1x RTX 5090) or 32-48 GB unified (MacBook Pro M5 Pro) | **`Qwen/Qwen3.8-27B`** (Aug 2026, Apache 2.0) fits with large headroom; **`Qwen/Qwen3.6-35B-A3B`** (Apr 2026, Apache 2.0, MoE) also fits at 4-6-bit and decodes faster on unified-memory hardware because only ≈3B parameters activate per token | Dense ≈27B, or MoE 35B total / 3B active (256 experts, 8 routed + 1 shared per token) | 14.2 GB for Qwen3.8-27B; ≈20-26 GB for Qwen3.6-35B-A3B at 4-6-bit |
| 48 GB unified (MacBook Pro M5 Pro) | Qwen3.8-27B fits easily; **`meta-llama/Llama-4-Scout-17B-16E`** (109B total, MoE) does not quite fit | MoE, 17B active / 16 experts | 55.6 GB required, exceeds 48 GB |
| 64 GB VRAM (dual RTX 5090) | **`meta-llama/Llama-4-Scout-17B-16E`** | MoE, 109B total, 17B active | 55.6 GB for weights; it loads, but the remaining 8.4 GB is limited once runtime and KV cache are included |
| 96-128 GB (RTX PRO 6000, MacBook Pro M5 Max, DGX Spark, Ryzen AI Halo) | Llama-4-Scout, or smaller coding candidates such as Qwen3-Coder-Next and GLM-4.7-Flash. Qwen3.8-Flash-Next is conditional on the build and runtime. | See the December examples below | Reserve memory for the serving workload and the rest of the system |
| 192-256 GB (dual RTX PRO 6000, Mac Studio M5 Ultra) | **`deepseek-ai/DeepSeek-V4-Flash-0731`** (MIT, GA release July 30-31, 2026) fits within the published third-party weight estimates on both configs; `meta-llama/Llama-4-Maverick-17B-128E` (≈400B total, MoE, community license) fits only on the 256 GB config | MoE, 304B total / 13B active per NVIDIA's official Build model card; the earlier preview build was 284B total at the same 13B active, and neither DeepSeek nor NVIDIA states why the GA release's total grew | No official VRAM figure exists. Third-party quantized estimates for the GA release cluster around 100-170 GB (Unsloth: ≈103 GB at 3-bit, ≈162 GB at "lossless" 8-bit; Spheron: ≈166 GB at INT4; `llmfit`: 155.8 GB). The upper end leaves about 22 GB before runtime and KV cache on a 192 GB system. Llama-4-Maverick-17B-128E needs 205.7 GB, so it fits 256 GB and does not fit 192 GB at that estimate |
| 2× DGX Spark, 128 GB per node | **`LibertAIDAI/GLM-5.3-Flash-NVFP4`**, a third-party NVFP4 quantization of Zhipu/Z.ai's `GLM-5.3-Flash` (MIT license, 1,048,576-token context, first natively multimodal model in the GLM-5 line: text, image, and video). Z.ai announced it officially on Aug 26, 2026, after running it anonymously as "Ox Alpha" on OpenRouter and OpenCode from Aug 20 | MoE, 320B total / 18B active across 45 layers, distinct from the 743B-parameter `GLM-5.3` flagship SKU below | ≈181 GiB of weights, down from 598.5 GiB in BF16. Routed FFN tensors use NVFP4 (≈97% of parameters). The maintainers report a per-expert round-trip cosine of about 0.99665. At about 194 GB, the checkpoint exceeds a 192 GB weight budget. The November 3 SGLang configuration handled two requests at 64K and failed at eight requests at 128K. The maintainers document SGLang with tensor parallelism across two GB10 nodes and now also link a dedicated vLLM recipe. [Checkpoint and recipes](https://huggingface.co/LibertAIDAI/GLM-5.3-Flash-NVFP4). |
| 256 GB, Mac Studio M5 Ultra | **GLM-5.3-Flash** in two separate 4-bit oMLX builds | Same base model, with the Jundot oQ4e and Vontra oQ4-MTP conversions | Fireside Labs used oQ4e for speed tests and oQ4-MTP for speculation and most quality tests. The Spark NVFP4 weight estimate and concurrency figures above describe a different checkpoint and runtime. [Fireside Labs runs](https://github.com/fireside-labs/m5-ultra-llm-benchmarks). |
| 512 GB-class or offload | **`zai-org/GLM-5.2`** (≈753B total, MoE, MIT). GLM-5.3 (743B total, announced Aug 14, 2026) is the coding post-training upgrade. GLM-5.3-Flash is a separate, smaller model. | MoE, ≈40B active / 256 experts | The 385.9 GB weight estimate is below 512 GB. Verify checkpoint support and serving headroom on the exact runtime. |
| Any config on this page | **`deepseek-ai/DeepSeek-V4-Pro-0813`** (1.6T total, MoE, MIT, GA Aug 13, 2026) | MoE, **49B active** (officially confirmed) | 845.4 GB, does not fit |
| Any config on this page | **`Qwen/Qwen3.8-2.4T-A95B`** (2.4T total, MoE, open-weight base of the hosted Qwen3.8-Max) | MoE, ≈95B active / 512 experts | 1,253 GB, does not fit |
| Any config on this page | **`MoonshotAI/Kimi-K3`** (**2.8T total**, confirmed via Moonshot's own GitHub repo, Aug 2026) | MoE, 16 of 896 experts active (≈50B active, calculated) | ≈1,430 GB estimated (extrapolated from DeepSeek-V4-Pro's VRAM-per-parameter ratio; `llmfit`'s own entry for this repo reports an incorrect 5,527B total and was not used) |

Sources for the officially-confirmed figures: [gpt-oss-20b model card](https://huggingface.co/openai/gpt-oss-20b), [Qwen3.8-27B](https://huggingface.co/Qwen/Qwen3.8-27B), [Qwen3.6-35B-A3B](https://huggingface.co/Qwen/Qwen3.6-35B-A3B), [Qwen3.8-2.4T-A95B](https://huggingface.co/Qwen/Qwen3.8-2.4T-A95B), [Llama 4 announcement](https://ai.meta.com/blog/llama-4-multimodal-intelligence/), [Llama-4-Scout model card](https://huggingface.co/meta-llama/Llama-4-Scout-17B-16E), [DeepSeek-V4-Flash-0731 model card](https://huggingface.co/deepseek-ai/DeepSeek-V4-Flash-0731) and [NVIDIA's Build model card](https://build.nvidia.com/deepseek-ai/deepseek-v4-flash-0731/modelcard) for the 304B/13B figures (third-party VRAM estimates from [Unsloth's deployment guide](https://unsloth.ai/docs/models/deepseek-v4) and [Spheron's GPU recommender](https://www.spheron.network/tools/gpu-recommender/deepseek-ai/DeepSeek-V4-Flash-0731/)), [DeepSeek-V4-Pro model card](https://huggingface.co/deepseek-ai/DeepSeek-V4-Pro), [GLM-5.2 announcement](https://datanorth.ai/news/zhipu-ai-releases-glm-5-2), [Kimi K3 GitHub repo](https://github.com/MoonshotAI/Kimi-K3), [GLM-5.3-Flash model card](https://huggingface.co/zai-org/GLM-5.3-Flash), [Artificial Analysis GLM-5.3-Flash](https://artificialanalysis.ai/models/glm-5-3-flash), [GLM-5.3-Flash-NVFP4 checkpoint](https://huggingface.co/LibertAIDAI/GLM-5.3-Flash-NVFP4), [Tutanka01's 2x DGX Spark deployment repo](https://github.com/Tutanka01/glm5.3-flash-2x-dgx-spark-nvfp4), [kingjones30's 2x DGX Spark benchmark repo](https://github.com/kingjones30/GLM-5.3-Flash-2x-DGX-Spark).

**GLM-5.3-Flash-NVFP4 reports vary with the engine and speculative decoding.** The model card documents a community run with a draft model and provides no benchmark by the checkpoint authors. Three third parties ran the checkpoint on the same class of hardware, a 2x DGX Spark pair, within two days of each other (Aug 26-27, 2026) and reported three different results. `Tutanka01/glm5.3-flash-2x-dgx-spark-nvfp4`, a single-author repo created Aug 26 with one star, uses SGLang and measured ≈18 tokens/sec end to end, with no benchmark method documented. `kingjones30/GLM-5.3-Flash-2x-DGX-Spark`, posted to an NVIDIA developer forum thread on Aug 27, uses a modified vLLM (NoPE-MLA zero-padding, Marlin MoE kernels) plus the checkpoint's own MTP-5 speculative decoding, and reports a three-run median of 24.74 tok/s for code, 30.30 tok/s for structured output, and 19.58 tok/s for prose; without speculative decoding, the same setup drops to a flat 14.6 tok/s, which its author attributes to the decode being bound by MoE memory bandwidth. A separate NVIDIA forum thread, titled with a "43.4 tok/s PEAK" claim, reports that single number with no benchmark method disclosed at all. The gap between 18, the 24.7-30.3 range, and 43.4 tok/s on the same two machines is most plausibly explained by engine choice (SGLang versus a hand-patched vLLM) and the presence or absence of MTP-5 speculative decoding, a hypothesis the two documented threads support but neither confirms outright. Treat all three numbers as community-reported field results, not independently verified benchmarks, and rerun the Benchmark Protocol section above before sizing a purchase around any of them.

**The residency column above assumes every expert must be resident in VRAM or unified memory. It covers weights, not the complete runtime budget.** `llmfit` reports both a "full model" figure and a much smaller "active" figure (for example DeepSeek-V4-Pro-0813 shows 845.4 GB full versus 63.6 GB active). The active figure describes the compute cost of a single forward pass; the full-model figure is what a naive all-in-accelerator-memory deployment needs. Runtime allocations, context length, KV-cache precision, batch size, and concurrent sequences consume additional memory. A shortcut does exist for MoE models, but it moves the constraint rather than removing it: the full expert set must stay resident somewhere fast (system RAM, not VRAM), and only the experts selected for the current token get streamed to the GPU or computed on CPU.

Two real projects implement exactly this. `llama.cpp`'s `--n-cpu-moe`/`--cpu-moe` flags keep MoE expert tensors in CPU RAM while streaming the active ones to GPU over PCIe per token, confirmed via the project's own GitHub docs and issue discussions. [FreeToken](https://github.com/FlashML-org/FreeToken) (Apache 2.0, [arXiv paper](https://arxiv.org/abs/2608.16157), authors including Song Han and Ion Stoica) goes further with a bandwidth-adaptive `hybrid` mode: it profiles a machine's PCIe-vs-host bandwidth ratio (`ft bench bw`) and splits expert cache misses between "fetch over PCIe" and "compute in place on CPU," with an LRU cache of experts on GPU reusing whichever ones were active on the previous token. FreeToken's own README claims 3-4x faster decode and 6-30x faster prefill than Ollama on MoE models; that figure comes from the paper's authors, not an independent benchmark. FreeToken officially supports DeepSeek-V4-Flash, GLM-5.2, GLM-4.7, Qwen3.6/3.5 MoE, and gpt-oss, among others, and its `ft launch claude` command wires a locally-served model directly into Claude Code via FreeToken's Anthropic-compatible API. Community-reported (not independently verified) throughput numbers relayed on Slack: an 8 GB laptop GPU with 64 GB RAM running a 35B MoE model at 39.3 tokens/sec, an RTX 5090 with 192 GB RAM running DeepSeek-V4-Flash (284B) at 22 tokens/sec, and a 96 GB workstation GPU with 512 GB RAM running GLM-5.2 (753B) at 14.9 tokens/sec.

CPU offload changes where weights live. It still needs capacity for the chosen checkpoint plus runtime overhead and context. The GLM-5.2 account above used a discrete GPU and 512 GB of host RAM. This does not establish a working Mac configuration. The 845.4 GB DeepSeek-V4-Pro estimate also exceeds 512 GB, even before overhead. The cited FreeToken results do not establish that build on a 512 GB machine.

### Deployable coding model candidates

| Model build | What the source establishes |
|---|---|
| [Qwen3-Coder-Next Q4_K_M](https://huggingface.co/Qwen/Qwen3-Coder-Next-GGUF/tree/b82fb7382639d97b38fa7672e526c760c2fb358e/Qwen3-Coder-Next-Q4_K_M) and [GLM-4.7-Flash](https://huggingface.co/zai-org/GLM-4.7-Flash) | Qwen publishes about 48.4 GB of GGUF files. Z.ai lists 30B total and 3B active for GLM-4.7-Flash. Both are candidates to qualify on a 128 GB host, with memory and quality depending on the exact build. |
| [Qwen3.8-Flash-Next UD-Q3_K_XL](https://gpuwerk.com/models/qwen38-flash-next/) | GPUwerk lists 89.5 GB of weights and about 95 GB for its Spark preset. This supports a starting configuration on that service. Check context, cache and mixed-load headroom before using that number for a different runtime. |
| GLM-5.3-Flash 4-bit and DeepSeek-V4-Flash-0731 | [Fireside Labs](https://github.com/fireside-labs/m5-ultra-llm-benchmarks) publishes runs on a 256 GB M5 Ultra with oMLX. The DeepSeek build tested was 0731. The GLM checkpoint and runtime on Mac differ from the NVFP4 Spark setup above. |
| DeepSeek-V4.1-Flash-1017 and -1214 | The [1017 community recipe](https://github.com/Elevatormusic/DeepSeek-V4.1-Flash-1017-EXL3-TensorFold-2x-DGX-Spark) uses two 128 GB Sparks, a 2.9-bit quantization and SSD-resident Engram tables. The current [1214 model card](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214) lists 763B parameters. See the [1214 throughput table](#deepseek-flash-1214-throughput) for separate published runs on Spark, Mac and multi-GPU systems. |

Coding evidence also belongs to one configuration. The [Pairing Matters results](https://raw.githubusercontent.com/lisazhao-gz/pairing-matters/main/data/cell_summary.csv) report 61 resolutions out of 100 for Qwen3-Coder-Next with OpenCode. The study used an FP8 checkpoint served through vLLM on H100 NVL. Qualify the GGUF build and your own harness on the same acceptance tests before relying on either result.

The frontier gap still widened rather than narrowed since the previous generation covered here: DeepSeek-V3 needed 350.6 GB at 4-bit, its August 2026 successor DeepSeek-V4-Pro needs 845.4 GB in full-VRAM terms, and neither Qwen's 2.4T-parameter MoE nor Moonshot's 2.8T-parameter Kimi-K3 fit on anything in this hardware lineup even with CPU offload, including the €30,000+ dual RTX PRO 6000 workstation. Reaching that class of model at usable speed requires either quantization aggressive enough that `llmfit` no longer rates it usable, or a budget and interconnect (NVLink-class, not the PCIe-only multi-GPU builds on this page) well past this page's scope.

---

## Which local machine for which usage

The two tables above answer "what fits where." This section answers a different, more common question: given what you actually want to do, which of the fourteen configurations is the right one to buy. Same underlying data, organized by use case instead of by price.

![Three questions, one machine: what's the usage, trying it out, daily coding one model, or 24/7 production](../images/local-vs-cloud-decision-tree.webp)

| Usage | Recommended configuration(s) | Model class this targets | Why |
|---|---|---|---|
| Trying local inference cheaply, side project, budget under €2,000 | Mac mini M6 (32 GB) or RTX 5060 Ti 16 GB workstation | `gpt-oss-20b`, `Qwen3.8-27B` at a heavier quant | Cheapest entry point that runs a real current-generation model, not a toy fine-tune |
| Daily coding assistant, one model up to ≈30B, real context window | Mac mini M5 Pro (64 GB) or MacBook Pro M5 Pro (48 GB) | `Qwen3.8-27B` comfortable; `Llama-4-Scout` too tight | 48-64 GB gives one model room plus enough context to be useful, not just a benchmark pass |
| Mid-size MoE (≈100B total, ≈17B active) at good throughput | Dual RTX 5090 workstation (64 GB aggregate, with a backend that supports tensor splitting) or a 96-128 GB unified config (DGX Spark, Ryzen AI Halo, MacBook Pro M5 Max) | `Llama-4-Scout-17B-16E` | 55.6 GB of weights does not fit one 32 GB RTX 5090; 64 GB leaves limited runtime and context headroom, while 96-128 GB is safer |
| Frontier MoE with CPU offload | Size system RAM for the exact checkpoint, then verify runtime support and speed | GLM-5.2 has a community result on a 512 GB host with a discrete GPU | DeepSeek-V4-Pro-0813's cited estimate exceeds 512 GB. Confirm a working build before sizing a purchase. |
| Largest model this page supports at full-accelerator-memory residency, no offload tricks | Mac Studio M5 Ultra (256 GB) or dual RTX PRO 6000 Blackwell (192 GB combined) | `DeepSeek-V4-Flash-0731` fits within the available third-party weight estimates on both; `Llama-4-Maverick-17B-128E` fits only on the 256 GB config | ≈100-170 GB (third-party quantized estimates, no official figure) for DeepSeek-V4-Flash-0731; the upper estimate leaves limited runtime headroom on 192 GB. Llama-4-Maverick needs 205.7 GB and does not fit 192 GB |
| Local fine-tuning or training, not inference-only | RTX PRO 6000 Blackwell workstation (single or dual) | Depends on target model | Training needs VRAM headroom beyond weight residency for optimizer states and gradients, a cost this page's inference-only figures don't model |
| Sustained heavy or 24/7 production serving | Compare purchase, dedicated rental, and elastic rental | Exact production model and service level | Utilization, power, maintenance, availability, and the required GPU class determine the result; the hourly price alone does not |
| CUDA required (fine-tuning, CUDA-only tooling, later deployment to NVIDIA servers) | DGX Spark or an NVIDIA workstation | Depends on target model | One software stack from desk to server; GB10 also measured 1.8-3.8x faster prefill than a Strix Halo laptop at 0-32K context. Since October 2026 the 128 GB Spark lists at $6,950; the 64 GB OEM variant (from $4,999) keeps CUDA and 273 GB/s but halves the memory that decides which model loads |
| A few people sharing one machine | See [One machine for a small team](#one-machine-for-a-small-team) | ≈27-35B, quantized | Sequential use works; parallel agents compete for the same bandwidth, and llama.cpp-style servers can lose aggregate throughput under concurrency |

```mermaid
flowchart TD
    A([What's the local usage?]) --> B{Trying it out, under €2,000?}

    B -->|Yes| C([Mac mini M6 32GB or RTX 5060 Ti 16GB])
    B -->|No| D{Daily driver, one model up to 30B?}

    D -->|Yes| E([Mac mini M5 Pro 64GB or MacBook Pro M5 Pro])
    D -->|No| F{Mid-size MoE, about 100B total?}

    F -->|Yes| G([RTX 5090 workstation or 128GB unified])
    F -->|No| H{Frontier MoE, reduced tok/s OK?}

    H -->|Yes| I([Any workstation, 512GB+ RAM, CPU offload])
    H -->|No| J{Full-residency flagship, up to 400B?}

    J -->|Yes| K([Mac Studio M5 Ultra or dual RTX PRO 6000])
    J -->|No| L{Training, not just inference?}

    L -->|Yes| M([RTX PRO 6000 workstation, extra headroom])
    L -->|No, 24/7 serving| N([Compare purchase and rental TCO])

    style A fill:#F5E6D3,color:#333
    style B fill:#E87E2F,color:#fff
    style D fill:#E87E2F,color:#fff
    style F fill:#E87E2F,color:#fff
    style H fill:#E87E2F,color:#fff
    style J fill:#E87E2F,color:#fff
    style L fill:#E87E2F,color:#fff
    style C fill:#7BC47F,color:#333
    style E fill:#7BC47F,color:#333
    style G fill:#7BC47F,color:#333
    style I fill:#7BC47F,color:#333
    style K fill:#7BC47F,color:#333
    style M fill:#7BC47F,color:#333
    style N fill:#6DB3F2,color:#fff

    click C href "#fourteen-comparable-hardware-configurations" "Entry tier"
    click E href "#fourteen-comparable-hardware-configurations" "Daily driver tier"
    click G href "#what-actually-fits-named-models" "Mid-size MoE tier"
    click I href "#what-actually-fits-named-models" "CPU-offload MoE serving"
    click K href "#what-actually-fits-named-models" "Full-residency flagship tier"
    click M href "#fourteen-comparable-hardware-configurations" "Training headroom"
    click N href "#one-year-cost-projections" "Compare total cost"
```

<details>
<summary>ASCII version</summary>

```
What's the local usage?
└─ Trying it out, under €2,000?
   ├─ Yes → Mac mini M6 32GB or RTX 5060 Ti 16GB
   └─ No  → Daily driver, one model up to 30B?
            ├─ Yes → Mac mini M5 Pro 64GB or MacBook Pro M5 Pro
            └─ No  → Mid-size MoE, about 100B total?
                     ├─ Yes → RTX 5090 workstation or 128GB unified
                     └─ No  → Frontier MoE, reduced tok/s OK?
                              ├─ Yes → Any workstation, 512GB+ RAM, CPU offload
                              └─ No  → Full-residency flagship, up to 400B?
                                       ├─ Yes → Mac Studio M5 Ultra or dual RTX PRO 6000
                                       └─ No  → Training, not just inference?
                                                ├─ Yes             → RTX PRO 6000 workstation, extra VRAM headroom
                                                └─ No, 24/7 serving → Compare purchase and rental TCO
```

</details>

---

## Serving engine tuning: vLLM in production

The tables above answer what hardware to buy. They say nothing about whether that hardware's throughput actually reaches users: the serving engine and its configuration decide that. [vLLM](https://docs.vllm.ai/) is the default open-source serving engine behind most self-hosted OpenAI-compatible deployments, including the CPU-offload MoE row above. These are the configuration levers with a documented effect, and what the official docs actually say about each, per the [vLLM optimization guide](https://docs.vllm.ai/en/stable/configuration/optimization/) (August 2026 snapshot; vLLM ships new releases roughly every two weeks, so re-check exact defaults before relying on them).

### Compilation optimization levels

Set with `-O` on `vllm serve`, or `compilation_config` in the Python API.

| Level | What it does |
|---|---|
| `-O0` | No optimizations. Fastest startup, lowest runtime performance. |
| `-O1` | Simple compilation, fast fusions, `PIECEWISE` CUDA graphs. |
| `-O2` | Default. Additional compilation ranges, more fusions, `FULL_AND_PIECEWISE` CUDA graphs. |
| `-O3` | Documented as "currently equal to `-O2`", reserved for future experimental optimizations. |

`-O2` being the documented default matches the "production sweet spot" framing that circulates in serving write-ups. What does not hold up: treating `-O3` as a distinct, more aggressive production tier. As of this snapshot, vLLM's own docs state `-O3` is identical to `-O2` in practice.

### Prefix caching

Automatic prefix caching hashes each KV-cache block by its token content plus the tokens preceding it, so a second request sharing a prompt prefix (a fixed system prompt, a repeated few-shot template) reuses already-computed blocks instead of recomputing them. It is on by default in V1; `--prefix-caching-hash-algo` (default `sha256`) is the tunable. vLLM's design docs call it "almost a free lunch" but publish no quantified Time To First Token or cost figure, official or otherwise. Treat any specific percentage attached to this feature (a commonly repeated "30-50% cost cut" among others) as anecdotal until measured on your own shared-prefix workload.

**On hybrid models, check prefix caching together with speculative decoding and the tool calls.** NVIDIA's DGX Spark recipe for `nvidia/Qwen3.6-35B-A3B-NVFP4` ran vLLM 0.24.0 with MTP speculative decoding, prefix caching and an FP8 KV cache. With 46 tools in the request, the model wrote its tool call as malformed XML in `content`, returned `finish_reason: stop` and no `tool_calls`; 20-45 tools passed. The reporter first blamed the NVFP4 quantization, then attributed the failure to MTP combined with prefix caching on Qwen3.6's hybrid Gated-DeltaNet architecture. An independent tester measured 1 failure in 111 calls on vLLM 0.24.0 with both features, 120 of 120 with prefix caching alone, and 120 of 120 on vLLM 0.26.0 with both; the reporter then got 120 calls and 0 malformed on 0.26.0 with MTP at three speculative tokens. The issue was still open on September 5, 2026, with a separate FlashInfer memory bug on GB10 with MTP noted. Source: [NVIDIA/dgx-spark-playbooks#89](https://github.com/NVIDIA/dgx-spark-playbooks/issues/89), re-read October 24, 2026. The failure was intermittent, so a short smoke test can miss it: replay a long tool list many times before trusting a serving configuration for an agent.

### Chunked prefill

On by default in V1. It splits a long prompt's prefill into chunks and interleaves them with in-flight decode steps from other requests, instead of letting one large prefill block the batch. The tuning knob is `max_num_batched_tokens`: smaller values (around 2048) favor decode latency because fewer prefill chunks slow down token-by-token generation for other requests, while larger values favor time-to-first-token. vLLM's own guidance is `max_num_batched_tokens > 8192` for smaller models on large GPUs.

### KV cache preemption

When KV-cache space runs out for the current batch, vLLM evicts (preempts) a request and recomputes it later, rather than crashing with an out-of-memory error. In V1, the default preemption mode is `RECOMPUTE`, not swap-to-CPU-and-restore, because recomputation has lower overhead in the current architecture. The levers that reduce how often preemption fires: `gpu_memory_utilization` up, `max_num_seqs` down, `tensor_parallel_size` and `pipeline_parallel_size` up (both shard the model and free per-GPU memory for KV cache). Preemption is the correctness fallback for running out of memory; these four settings are what actually keeps you from hitting it.

### Parallelism strategies

Four independent axes, [combinable](https://docs.vllm.ai/en/latest/serving/parallelism_scaling/):

| Mode | Splits | Typical use |
|---|---|---|
| TP (tensor parallel) | Weight matrices across GPUs | Model too large for one GPU's VRAM |
| PP (pipeline parallel) | Layers across GPUs or nodes | Multi-node scaling, usually TP within a node and PP across nodes |
| DP (data parallel) | Full model replicated per GPU/group | Raw concurrency scaling when the model already fits on one GPU/group |
| EP (expert parallel) | MoE expert weights across GPUs | Mixture-of-experts models; each GPU/rank hosts a subset of experts |

A documented production pattern for large MoE models: 1-way tensor parallel, 8-way data-parallel attention, 8-way expert-parallel MoE layers, with attention weights replicated across all 8 GPUs while expert weights are sharded across them. Common convention: TP size equals GPUs per node, PP size equals number of nodes.

### CPU and NUMA: a real bottleneck, but not a vLLM flag on CUDA

Tokenization, chat-template rendering, request scheduling, and multimodal preprocessing all run on CPU before anything reaches the GPU. Under long sequences and large batches, tokenization alone has been measured at up to roughly 80% of added latency in CPU-contended configurations ([arXiv:2603.22774](https://arxiv.org/html/2603.22774v1)). That part holds up: inference is not GPU-only. What does not hold as commonly stated: vLLM's documented CPU-binding and NUMA-pinning feature is scoped to the [`vllm-ascend` plugin](https://docs.vllm.ai/projects/ascend/en/latest/user_guide/feature_guide/cpu_binding.html) (Huawei NPU, ARM servers only): its own docs say explicitly "No action needed on x86_64". For a standard CUDA multi-socket server, such as the dual-RTX-PRO-6000 or dual-RTX-5090 configurations on this page, there is no documented vLLM NUMA engine argument to reach for. The available lever is OS-level `numactl` pinning of the vLLM process, done outside vLLM, not a vLLM setting.

### Multimodal (VLM) serving

Three flags reduce repeated image or video preprocessing for vision-language models:

- `mm_encoder_tp_mode="data"` splits batched multimodal input across TP ranks (data-parallel encoding) while each rank still hosts the full encoder weights.
- `mm_processor_cache_gb` sets the size in GiB of the cache that avoids reprocessing multimodal inputs already seen; defaults to 4 GiB, `0` disables it.
- `mm_processor_cache_type="shm"` moves the cache payload into shared memory accessible across worker processes, keeping only cache keys on the primary process.

### What to tune first

No official vLLM-published priority ranking exists. The order below follows where each feature sits in the request path (prefill/decode scheduling before OOM-avoidance before scale-out), not a benchmarked ranking:

1. Prefix caching and chunked prefill (on by default in V1; confirm they are not disabled)
2. `gpu_memory_utilization` and `max_num_batched_tokens`
3. `max_num_seqs` and KV-cache preemption headroom
4. Parallelism strategy (TP/PP/DP/EP) once single-GPU tuning is exhausted
5. Multimodal cache flags, if serving VLMs

---

## Coding agent setup: Apple Silicon with MLX

vLLM does not target Apple Silicon; on a Mac, the equivalent decision (model, runtime, memory budget) runs through [MLX](https://github.com/ml-explore/mlx), Apple's own array framework, and the ecosystem built on it. This section covers what to run and how, for the specific case of a local coding agent on a unified-memory Mac (the 96-128 GB configs on this page: MacBook Pro M5 Max, Mac Studio, Mac mini M5 Pro).

### Model choice: one MoE for daily use, one dense model in reserve

| Model | Architecture | License | Context | Published benchmarks |
|---|---|---|---|---|
| [`Qwen/Qwen3.6-35B-A3B`](https://huggingface.co/Qwen/Qwen3.6-35B-A3B) | MoE, 35B total / ≈3B active (256 experts, 8 routed + 1 shared per token) | Apache 2.0 | 262,144 native, extensible to ≈1.01M | SWE-Bench Verified 73.4, LiveCodeBench v6 80.4, MMLU-Pro 85.2, GPQA 86.0 (model card) |
| [`Qwen/Qwen3.8-27B`](https://huggingface.co/Qwen/Qwen3.8-27B) | Dense, ≈27B | Apache 2.0 | 262,144 native | Same architecture as the April 2026 `Qwen3.6-27B`, all gains from post-training: Terminal-Bench 2.1 73.0 (vs 63.4), SWE-Bench Pro 61.7 (vs 53.5), LiveCodeBench v6 90.3 (vs 83.9) |

Both figures are pulled directly from each model's HuggingFace card, verified in this session. `Qwen3.8-27B` is already this page's reference dense model (see the hardware table above); it supersedes the older `Qwen3.6-27B` dense release that circulates in some August 2026 write-ups (including a widely shared local-Mac-inference report reviewed while writing this section) as the "quality" pairing for `Qwen3.6-35B-A3B`. Since `Qwen3.8-27B` is strictly better on every benchmark where a comparison exists and is already the model this page uses elsewhere, use it instead of `Qwen3.6-27B` as the dense fallback: same weight footprint, no reason to run the older one.

The MoE-for-speed, dense-for-depth split matches this page's [MoE CPU-offload discussion](#what-actually-fits-named-models) at a smaller scale: `Qwen3.6-35B-A3B` activates ≈3B parameters per token, so it decodes closer to a 3B model's speed while retaining a 35B model's trained capacity, at the cost of ≈20-26 GB of resident weights (4-6-bit) instead of a 3B model's ≈2 GB. On a 96-128 GB unified-memory Mac, both models fit simultaneously with room left for a large KV cache, meaning you can keep the MoE model loaded for everyday agent turns and swap in the dense model for a harder single request rather than choosing one permanently.

### Runtime comparison: what is verified, what is vendor-reported, what is neither

Four runtimes expose an OpenAI-compatible local API on Apple Silicon. They are not interchangeable in practice, and the size of the gap between them is the single biggest lever in this section, larger than model choice for a given quality target.

| Runtime | What it is | Verified in this session |
|---|---|---|
| [MLX](https://github.com/ml-explore/mlx) / [`mlx-lm`](https://github.com/ml-explore/mlx-lm) | Apple's own array framework; `mlx-lm` provides model loading, quantization, and an OpenAI-compatible server via `mlx_lm.server` | Current release is v0.31.3 (checked directly against the GitHub releases page); speculative decoding exists in the codebase (a v0.31.2 changelog entry references a fix to it), confirming the feature is real and current, though the specific speedup and draft-acceptance percentages that circulate for it come from third-party blogs, not an official MLX benchmark, and were not independently reproduced here |
| [`llama.cpp`](https://github.com/ggml-org/llama.cpp) (Metal backend) | `llama-server` with the Metal backend | [Issue #23752](https://github.com/ggml-org/llama.cpp/issues/23752), now closed, reports 19.3-22.4 tok/s with MTP versus 25.3 without it on an M1 Max and Qwen3.5-9B-Q4_K_M. The result is specific to that build and setup. |
| [LM Studio](https://lmstudio.ai/) (`mlx-engine`) | LM Studio's own MLX-based backend on Mac | [LM Studio's own blog post](https://lmstudio.ai/blog/mlx-engine-agentic-workloads) on `mlx-engine` v1.8.5, an official first-party source, reports on an M3 Max/36 GB: 82% less extra RAM in parallel long-prompt workloads (6.47 GB down to 1.18 GB), parallel-chat throughput up 2.2x (15.24 to 33.97 output tok/s), and a repeated-image prompt going from 23.79s to 6.88s (uncached prompt tokens dropping from ≈3,730 to 145) thanks to disk-backed KV-cache restoration. These are vendor-published, not independently reproduced, but the source is LM Studio's own engineering blog, not a third-party aggregator |
| [Ollama](https://ollama.com/) | General-purpose runtime, switched to an MLX backend on Mac | Real (documented in Ollama's own release notes), but the specific "1.6-2x faster, 1,100 to 1,851 tok/s prefill" figures attached to this switch in circulating write-ups trace to a third-party review blog, not Ollama's own benchmarks; not independently reproduced here |

Compare MLX and llama.cpp with the model, quantization and context you intend to use. For speculative decoding, run both enabled and disabled on the same input. Include prefix reuse and tool calls in the comparison.

### A caution about Apple Silicon "benchmark" sites

Researching this section surfaced a cluster of content sites that appeared through 2026 and specialize in Apple-Silicon LLM throughput numbers (domain names withheld here since none of it should be relied on): several explicitly label their own headline tok/s figures as "estimates extrapolated from chip-family data," not measured runs, while presenting them in a table indistinguishable from measured results at a glance. One source cited in an initial pass of research for this section, presented as "Apple's own scalable inference paper" reporting a 5.8x TTFT improvement (245ms to 42ms) from prefix caching, does not exist as described: the underlying arXiv paper (2601.19139) is an independent submission (not from Apple) whose abstract reports different figures entirely (21-87% throughput gains, a 24.7x video-cache speedup, and a 21.7s-to-under-1s multimodal latency drop, no 245ms/42ms TTFT numbers at all). Treat any specific M5-Max tok/s figure you find outside a lab's own model card, an official runtime's release notes, or a reproducible community benchmark repo (like `omlx.ai`'s published run pages, which are vendor-published but at least link a specific model, quantization, and context length per number) as unverified until you measure it yourself with the [Benchmark Protocol](#benchmark-protocol-before-you-buy) above.

### Memory budget and context length

Unified memory is shared with macOS, the coding tools, and any builds on the host. Measure checkpoint residency, runtime buffers, and KV cache at the actual prompt and output lengths, then repeat at the target number of in-flight requests. Include a cold prefill, a reused prefix, and a cache miss after eviction. A model card's context window is a model limit. The serving limit can be lower because of the engine, configured slots, memory pressure, and time to first token.

### Several sessions on one Mac: the throughput is shared

A single session of `Qwen3.6-35B-A3B` is fast on an M5 Max. One oMLX run (v0.5.3, M5 Max with 64 GB, 4-bit, July 31, 2026) decodes at 131.0 tok/s with 1K of context, 122.4 at 4K, 118.4 at 8K, 113.3 at 16K and 104.3 at 32K, with peak memory at 22.9 GB ([oMLX run page](https://omlx.ai/benchmarks/nul8lotd)). That answers the one-user question. A coding-agent workload with five or more parallel sessions asks a different one: how the same machine divides its throughput.

The only same-machine concurrency comparison found is an open oMLX issue on a MacBook Pro M5 Max 128 GB running `mlx-community/Qwen3.6-35B-A3B-8bit`, with an ≈8K-token shared prefix, 256 output tokens and temperature 0:

| Concurrent streams | oMLX 0.6.4, aggregate | `mlx-lm` main (commit `77c33b14`), aggregate |
|---|---|---|
| 1 | ≈88 tok/s | ≈81 tok/s |
| 3 | 88.5 tok/s | 136.0 tok/s |
| 5 | 98.2 tok/s | 173.6 tok/s |

With `mlx-lm`, each of the five streams decoded at about 40 tok/s. Source: [jundot/omlx#3348](https://github.com/jundot/omlx/issues/3348), opened September 1, 2026, re-read October 24, 2026.

**The flat oMLX curve comes from the prefix cache, not from batching.** The maintainer explains that for Gated-DeltaNet hybrids such as Qwen3.5 and Qwen3.6, the prefix cache stores and matches only full blocks, because the recurrent state is snapshotted at block boundaries: 2,048 tokens on the M5 Max, 4,096 on 64 GB+ pre-NAX hosts. The test prefix ended about 1.9K tokens into a block, so every request re-read that tail and stalled the decode batch. On an M3 Ultra, padding the same prefix just past a boundary moved 3 and 5 streams from 68 and 76 tok/s to 129 and 174. On the reporter's M5 Max, with another hybrid model, padding cut warm-prefix time to first token from 0.91-0.93 s to 0.33 s and five concurrent requests from 6.8 s to 2.5 s wall-clock. A pull request linked from the issue (#3388) proposes exposing the effective block size through the API; partial-tail caching is tracked separately and was still open. Claude Code sessions share a long system prompt and tool schemas, which is exactly this pattern, so measure with your own prefix rather than with distinct short prompts.

**Non-hybrid models batch differently on the same server.** `gpt-oss-120b` on oMLX v0.4.1 and an M5 Max 128 GB went from 71.6 tok/s for one request to 132.5, 231.9 and 470.1 tok/s aggregate at 2, 4 and 8 requests (June 5, 2026; quantization and batched context not stated). Single-session decode on that run fell from 71.6 tok/s at 1K to 19.8 at 128K ([oMLX run page](https://omlx.ai/benchmarks/performance/5bpi935l)). The server, the model architecture and the prompt shape move concurrent throughput as much as the chip.

Two other M5 Max 128 GB results for the same model point the same way. EigenLabs' mixed 4-bit card reports ≈132 tok/s for one stream with `mlx-lm` and ≈254 tok/s aggregate at six with its MLX-Swift scheduler, with no engine versions or prompt size given ([EigenLabs card](https://huggingface.co/EigenLabs/Qwen3.6-35B-A3B-MLX-mixed-4bit)). A `vllm-mlx` fork's table gives 65.6 tok/s serial and 131.5 at four for the 4-bit MoE, measured September 4, 2026, on a Mac Studio whose exact chip is ambiguous on the page ([TimotejLabsky/vllm-mlx](https://github.com/TimotejLabsky/vllm-mlx)).

**The quantization changes tool-call reliability, not only speed.** Two community agent harnesses disagree. On an M4 Max 128 GB with five fake tools, `mlx-community/Qwen3.6-35B-A3B-4bit-DWQ` ran 210 of 210 rounds clean over three passes, while the flat 4-bit control had one empty response in 70 rounds ([BrownBear127/qwen-mlx-bench](https://github.com/BrownBear127/qwen-mlx-bench), April 18, 2026). A second workspace reports that the plain 4-bit build "produced a roughly 200-call runaway tool loop in both full passes at the 36 GB cap" and that `mlx-community/Qwen3.6-35B-A3B-OptiQ-4bit` "produced none"; its older DWQ finding was measured through a polluted system prompt and is marked superseded ([navikt/mlx-workspace](https://github.com/navikt/mlx-workspace/blob/main/MODELS.md)). Unsloth's "UD" (Dynamic 2.0) quants, often recommended for this model, choose a quant type per layer; no tool-calling comparison between UD and the MLX builds above was found. Pick the checkpoint by replaying your own agent loop, not by perplexity or decode speed.

At five streams, the measured 8-bit `mlx-lm` setup reached roughly 35-40 tok/s per request at its tested context. Recheck that rate under your workload, and keep it separate from aggregate throughput and time to first token. The cited tests do not establish ten concurrent sessions at 64-128K context on this chip.

### Running it as a persistent local API

```bash
# Install (Python 3.12, isolated venv recommended)
pip install mlx-lm

# Serve an OpenAI-compatible endpoint at http://127.0.0.1:8080/v1
mlx_lm.server \
  --model mlx-community/Qwen3.6-35B-A3B-4bit \
  --port 8080
```

To run it in the background from login and restart it on failure, use a macOS `launchd` user agent. For an unattended host, test how the service and workspace become available after a reboot, including before login if your deployment requires it.

```xml
<!-- ~/Library/LaunchAgents/local.mlx-llm.plist -->
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key><string>local.mlx-llm</string>
  <key>ProgramArguments</key>
  <array>
    <string>/usr/local/bin/mlx_lm.server</string>
    <string>--model</string><string>mlx-community/Qwen3.6-35B-A3B-4bit</string>
    <string>--port</string><string>8080</string>
  </array>
  <key>RunAtLoad</key><true/>
  <key>KeepAlive</key>
  <dict><key>SuccessfulExit</key><false/></dict>
</dict>
</plist>
```

```bash
launchctl load ~/Library/LaunchAgents/local.mlx-llm.plist
launchctl start local.mlx-llm
```

`RunAtLoad` starts the server at login; `KeepAlive` with `SuccessfulExit: false` restarts it if the process crashes. Swap the `ProgramArguments` for `llama-server` or `mlx-openai-server launch` to run a different runtime under the same supervision pattern. Point your coding agent's OpenAI-compatible base URL at `http://127.0.0.1:8080/v1`.

### Claude Code against a local MLX server

Claude Code itself sends Anthropic Messages requests (`/v1/messages`), so the server behind `ANTHROPIC_BASE_URL` must accept that format; an OpenAI-only endpoint needs a translation proxy in between. [Rapid-MLX](https://github.com/raullenchai/Rapid-MLX) (Apache-2.0) is an MLX-based server that answers both OpenAI-compatible (`/v1/chat/completions`, `/v1/responses`) and Anthropic Messages requests on one port, so Claude Code can use it directly. `pip install rapid-mlx` needs Python 3.12 or newer, and the server runs in the foreground, so start it in its own terminal:

```bash
# Terminal 1: install and serve (official builds send anonymous usage metadata;
# --no-telemetry, placed before `serve`, turns that off for this run)
pip install rapid-mlx
rapid-mlx --no-telemetry serve qwen3.5-4b-4bit --port 8000
```

```bash
# Terminal 2: point Claude Code at it
export ANTHROPIC_BASE_URL=http://127.0.0.1:8000
export ANTHROPIC_AUTH_TOKEN=local   # any value; the local server does not check it
export ANTHROPIC_MODEL=qwen3.5-4b-4bit
export ANTHROPIC_DEFAULT_HAIKU_MODEL=qwen3.5-4b-4bit
claude
```

`qwen3.5-4b-4bit` is a smoke-test model, not a recommendation. In one run by the Rapid-MLX maintainer (Claude Code 2.1.358, Mac Studio M3 Ultra, December 24, 2026), `claude -p` completed a `Write` tool call when the prompt gave an absolute path, but reported success without creating the file when it gave only a relative name. For agent work, serve one of the models from [model choice](#model-choice-one-moe-for-daily-use-one-dense-model-in-reserve) and replay your own loop before relying on it. No throughput figure is claimed here; measure with the [benchmark protocol](#benchmark-protocol-before-you-buy).

---

## Cloud GPU rental pricing

Hourly, on-demand, per GPU. USD figures kept as published; EUR given only where the provider quotes EUR directly.

| Provider | GPU | Price/hour |
|---|---|---|
| OVHcloud | H100 80 GB | €2.80 ($2.99) |
| OVHcloud | A100 80 GB | $3.07 |
| OVHcloud | L40S 48 GB | $1.80 |
| GPUwerk, dedicated ARM64 node (checked December 30, 2026) | DGX Spark GB10, 128 GB unified | $0.79, billed by the minute, excluding tax |
| RunPod (Secure Cloud) | L40S 48 GB | $0.99 |
| RunPod (Community Cloud) | L40S 48 GB | $0.79 |
| Lambda | H100 80 GB SXM | $3.99-4.29 depending on node size |
| Lambda | A6000 48 GB (previous-generation workstation GPU) | $1.09 |
| GMI Cloud | H100 80 GB | $2.00 |
| GMI Cloud | H200 | $2.60 |
| Hetzner (`GEX131`, dedicated bare-metal, not elastic hourly cloud) | RTX PRO 6000 Blackwell Max-Q 96 GB | €1.4247 (€889/month flat, excl. VAT) |
| Decentralized (Vast.ai-class marketplace) | H100 80 GB | $2.50-3.89 |
| AWS | H100 80 GB (no direct AWS tariff found; market range per [AltStreet](https://altstreet.investments/tools/gpu/gpu-price-comparison)) | $8.00-12.29, mid estimate $10 |
| AWS | H200, `p5en.48xlarge`, on-demand (8-GPU node, per GPU) | $7.91 |
| AWS | H200, `p5en.48xlarge`, spot (per GPU) | $3.37 |

AWS does not sell a single-GPU H200 instance: the smallest P5en node is already 8 GPUs at $63.30/hour total. For a "one GPU as a remote workstation" use case, OVHcloud, Lambda, GMI Cloud, or RunPod fit the shape of the need better than AWS. GMI Cloud in particular undercuts OVHcloud on H100 (\$2.00/h vs OVH's \$2.99/h). Hetzner's GEX131 is a dedicated server, not a per-second elastic cloud instance: it bills a flat monthly rate regardless of how many hours you actually use that month, which is why it doesn't appear in the hourly-prorated table below. Sources: [OVHcloud public price catalogs for France](https://eu.api.ovh.com/1.0/order/catalog/public/cloud?ovhSubsidiary=FR) and the [United States](https://api.us.ovhcloud.com/1.0/order/catalog/public/cloud?ovhSubsidiary=US), [Cloud Mercato H100-380](https://pcr.cloud-mercato.com/providers/ovh/flavors/H100-380), [Lambda pricing](https://lambda.ai/pricing), [RunPod L40S](https://www.runpod.io/gpu-models/l40s), [Vantage EC2 P5en](https://instances.vantage.sh/aws/ec2/p5en.48xlarge), [GMI Cloud pricing](https://www.gmicloud.ai/en/pricing), [Hetzner GEX131 press release](https://www.hetzner.com/pressroom/new-gex131/).

GPUwerk runs workloads in an ARM64 system container on the Spark. Check region and stock before starting, use compatible images, and verify workspace persistence and deletion conditions before relying on its storage. [Pricing](https://gpuwerk.com/pricing/), [tenant environment](https://gpuwerk.com/docs/tenant-environment/).

**Spot prices you can query yourself.** Nebius publishes its preemptible (spot) GPU prices through an unauthenticated API, `GET https://api.nebius.cloud/billing/v1alpha1/spot-price`, with up to 30 days of history through the `list-series` endpoint ([Nebius docs](https://docs.nebius.com/signup-billing/spot-prices)). A snapshot taken on November 4, 2026 at 13:43 UTC, per GPU-hour:

| GPU | Region code | Spot price/hour |
|---|---|---|
| B200 | `us-central1` / `me-west1` | $6.00 / $7.10 |
| B300 | `us-north1` / `uk-south1` / `eu-west2` | $6.00 / $6.79 / $8.60 |
| H200 | `us-central1` / `eu-north1` / `eu-west1` | $1.79 / $2.00 / $4.00 |
| H100 | `eu-north1` | $1.50 |
| RTX PRO 6000 | `uk-south2` / `eu-south1` / `us-central1` | $0.79 / $1.38 / $1.49 |

Spot capacity can be reclaimed at any time, prices move within the hour, and no B200 spot price was listed in an EU region at that moment. Map each region code to a country in Nebius' own region list before treating a row as EU-hosted; this page does not. At $6 per GPU-hour, an 8-GPU B200 node costs about $35,000 for 730 hours, against about $83,000 for AWS's `p6-b200.48xlarge` Capacity Blocks in Paris at $113.666/hour, read on October 28, 2026 for the same comparison. The two are not equivalent: one is preemptible and outside the EU, the other is a reserved block in France.

---

## One-Year cost projections

`annual cost = price/hour × hours/day × 365`. Three usage patterns, same GPU class (H100/H200), across providers.

This is a rental-spend model, not a complete total-cost-of-ownership calculation. It excludes persistent storage, data transfer, reserved-use discounts, local electricity and cooling, maintenance time, financing, resale value, downtime, and the cost of keeping spare capacity. It also does not make an H100 rental performance-equivalent to a cheaper local Mac or Ryzen system.

| Provider / GPU | 4h/day | 8h/day | 24/7 |
|---|---|---|---|
| OVH H100 80 GB | ≈€4,088 | ≈€8,176 | ≈€24,528 |
| GMI Cloud H100 80 GB | ≈$2,920 (≈€2,716) | ≈$5,840 (≈€5,431) | ≈$17,520 (≈€16,294) |
| GMI Cloud H200 | ≈$3,796 (≈€3,530) | ≈$7,592 (≈€7,061) | ≈$22,776 (≈€21,182) |
| Decentralized H100 (≈$3/h) | ≈$4,380 | ≈$8,760 | ≈$26,280 |
| Lambda H100 80 GB | ≈$6,263 (≈€5,825) | ≈$12,527 (≈€11,650) | ≈$37,580 (≈€34,955) |
| AWS H200 spot | ≈$4,925 (≈€4,580) | ≈$9,850 (≈€9,161) | ≈$29,547 (≈€27,479) |
| AWS H200 on-demand | ≈$11,552 (≈€10,743) | ≈$23,104 (≈€21,487) | ≈$69,309 (≈€64,457) |
| AWS H100 (≈$10/h estimate) | ≈$14,600 (≈€13,578) | ≈$29,200 (≈€27,156) | ≈$87,600 (≈€81,468) |

Hetzner's GEX131 (RTX PRO 6000 Blackwell 96 GB) doesn't fit this hourly-prorated format since it bills a flat €889/month regardless of hours used, but at 12 months of straight rental (€10,668/year) it is worth comparing directly against buying: see below.

Cross-referenced against the hardware table above:

**At light usage (4h/day), OVH's H100 rental spend for one year (≈€4,088) lands near the purchase price of a Ryzen AI Halo or DGX Spark (≈€3,700-4,700).** This is a cash-spend crossover, not a performance comparison. The H100, Ryzen, and DGX systems differ in memory, throughput, software support, and availability. Buying only becomes the lower-cost choice if the local machine can run the same workload at the required service level after power and operations are included.

**Hetzner's 96 GB dedicated rental costs less for one year than buying the workstation card alone, but the hardware variants are not equivalent.** A full year of GEX131 rental costs €10,668. Hetzner lists an RTX PRO 6000 Blackwell Max-Q at up to 300 W, while the ≈€14,000 purchase comparison uses the Workstation Edition rated at 600 W. Both expose 96 GB, but the power envelope can affect sustained throughput. The card-only spend crosses €10,668 after about 15.7 months; comparing against the complete €16,000-18,000 workstation moves the nominal crossing to roughly 18-20 months before local electricity, maintenance, and resale value. The supported conclusion is narrower than "rent always beats buy": GEX131 is a strong one-year option when 96 GB of accelerator memory is sufficient, but benchmark the exact workload before treating it as performance-equivalent to the workstation card.

![Annual spend comparison: about 14,000 euros for an RTX PRO 6000 Workstation card versus 10,668 euros for one year of a Hetzner GEX131 with an RTX PRO 6000 Max-Q](../images/local-vs-cloud-hetzner-math.webp)

*Spend comparison only. The rental uses the 300 W Max-Q variant; the purchase price uses the 600 W Workstation Edition. The graphic does not establish equivalent throughput.*

**GMI Cloud is the cheapest elastic (per-second, not dedicated) H100/H200 option found on this page, undercutting even OVHcloud.** At 24/7, GMI's listed H100 price produces ≈€16,294/year, versus ≈€24,528/year from OVH's listed H100 price. The accelerator name matches, but host CPU, storage, networking, availability, and service terms may differ.

**AWS on-demand list prices are not competitive in this snapshot for a single-GPU, workstation-shaped inference workload.** Even at 4h/day, the estimated AWS H100 spend (≈€13,578/year) approaches the purchase price of one RTX PRO 6000 workstation. At 24/7, the estimate reaches ≈€81,468/year. Enterprise discounts, existing AWS commitments, regional availability, managed services, and network locality can change that decision; the table only supports a conclusion about the public prices and workload shape compared here.

---

## Power consumption: Watts, watt-hours, joules per token

OVHcloud, AWS, Lambda, GMI Cloud, and Hetzner do not expose watts-per-token, kWh-per-1000-tokens, or a per-request energy figure for the GPU instances checked for this page. Anthropic and OpenAI also do not disclose energy-per-token or energy-per-query for Claude Opus 5, Sonnet 5, or GPT-5.6 Sol/Terra/Luna. The tables below separate official power ceilings, vendor measurements, independent measurements, and the small number of per-token energy measurements that are available.

**Official TDP and board power specs** (the ceiling the cooling and power delivery are designed for, not what a workload actually draws):

| Hardware | Power spec | Source |
|---|---|---|
| RTX 5090 | 575 W TDP, 950 W recommended PSU | [TechPowerUp](https://www.techpowerup.com/gpu-specs/geforce-rtx-5090.c4216) |
| RTX PRO 6000 Blackwell Server Edition | 400-600 W | [NVIDIA](https://www.nvidia.com/en-us/data-center/rtx-pro-6000-blackwell-server-edition/) |
| RTX PRO 6000 Blackwell Workstation Edition | 600 W | [NVIDIA](https://www.nvidia.com/en-us/products/workstations/professional-desktop-gpus/rtx-pro-6000-family/) |
| RTX PRO 6000 Blackwell Max-Q | 300 W | [NVIDIA](https://www.nvidia.com/en-us/products/workstations/professional-desktop-gpus/rtx-pro-6000-family/) |
| AMD Ryzen AI Max+ 395 (Ryzen AI Halo SoC) | 55 W nominal, 45-120 W configurable | [TechPowerUp](https://www.techpowerup.com/cpu-specs/ryzen-ai-max-395.c3994) |
| MacBook Pro 14" M5 Pro/M5 Max | 96 W USB-C adapter, 72.4 Wh battery | [Apple tech specs](https://support.apple.com/en-mide/126318) |
| NVIDIA DGX Spark | 240 W USB-PD adapter (ceiling only) | [NVIDIA](https://www.nvidia.com/en-us/products/workstations/dgx-spark/) |

**Whole-system measurements** (the Apple figures are vendor-published; the DGX Spark result is an independent review):

| Hardware | Measured power | Notes |
|---|---|---|
| Mac Studio, M3 Ultra (32-core CPU, 80-core GPU, 512 GB, 16 TB SSD) | 9 W idle, 270 W max | [Apple's own support document](https://support.apple.com/en-us/102027), wall-measured |
| Mac Studio, M1 Ultra (20-core CPU, 48-core GPU, 64 GB, 1 TB SSD) | 13 W idle, 215 W max | Same Apple document, for scale across generations |
| NVIDIA DGX Spark | 40-45 W idle, **60-90 W during typical LLM inference**, under 200 W under combined CPU+GPU stress | [ServeTheHome review](https://www.servethehome.com/nvidia-dgx-spark-review-the-gb10-machine-is-so-freaking-cool/4/), the only independently measured LLM-specific figure on this page |

No independently measured, LLM-specific power figure exists in the sources checked for the RTX 5090, the RTX PRO 6000 Blackwell family, or the Ryzen AI Halo platform. Anyone quoting a watts-per-token number for those specific GPUs today is extrapolating from the TDP, not reporting a measurement, and this page won't manufacture a fake-precise number to fill that gap.

**The one directly measured joules-per-token figure found**, from [ML.Energy's longitudinal analysis](https://ml.energy/blog/measurement/energy/llm-inference-energy-a-longitudinal-analysis/): Llama 3.1 8B on H100, batch size 64, dropped from 0.20 J/token (v2.0, September 2024) to 0.12 J/token (v3.0, December 2025), a 41% reduction from software and kernel improvements alone, same hardware. The 70B and 405B Llama 3.1 models showed comparable reductions (up to 15% and 39% respectively) between the same two software generations, though ML.Energy's public writeup doesn't give the absolute J/token value for those larger sizes. For the 8B measurement, the newer stack produced about 1.67 times as many tokens per joule on the same hardware. That software effect is large enough to invalidate comparisons built from GPU TDP alone.

**[Neuralwatt](https://portal.neuralwatt.com/pricing)** is the one inference provider found that publishes a real per-request energy figure in watt-hours, for GLM-5.2 variants, alongside its per-token pricing. The exact number moves: a check during this page's research showed ≈1.96 Wh for the standard variant and ≈1.17 Wh for the "fast" variant, while an earlier automated search the same day returned ≈2.29 Wh and ≈1.73 Wh for the same two variants. Neuralwatt runs a live energy-pricing page, so treat the exact figure as a snapshot that moves, not a fixed constant, and convert to joules per token only if you know the actual token count of your own requests (Wh × 3600 ÷ tokens).

**To measure your own hardware rather than guess**, [TokenPowerBench](https://github.com/chenxuniu/TokenPowerBench) (open source, MIT-style benchmarking tool, [arXiv paper](https://arxiv.org/html/2512.03024v1)) instruments GPU and system power through software telemetry and computes phase-aware joules-per-token, joules-per-response, and energy-delay-product metrics, without needing external metering hardware. The formula underlying every number on this page is simple: energy per token (joules) equals system power (watts) divided by throughput (tokens per second). Anyone can compute this for their own setup with a wall meter or `nvidia-smi`/`powermetrics` and a stopwatch; nobody should trust a watts-per-token number, including any that later gets added to this page, without knowing whether it came from a spec sheet, a wall measurement, or a guess.

---

## Energy efficiency by model architecture

The hardware section above answers "how many watts does the GPU draw." A separate question is "does the model itself matter": does a Mixture-of-Experts architecture, a smaller active-parameter count, or a lower-precision format actually cut energy per token, and do any of the labs behind the models named on this page say so. Checked directly against each model's own official card or repo, plus the two research benchmarks that measure this independently (ML.Energy, EnergyLLM-Bench).

**Meta is the only lab on this page that discloses training energy and carbon figures at all.** The [official Llama 4 model card](https://github.com/meta-llama/llama-models/blob/main/models/llama4/MODEL_CARD.md) reports, per model: Llama 4 Scout used 5.0 million H100 GPU-hours at 700 W per GPU, for 1,354 tons of location-based CO2eq (0 tons market-based, meaning Meta's own electricity purchases were matched to clean sources); Llama 4 Maverick used 2.38 million GPU-hours for 645 tons location-based CO2eq. These are training figures, not inference measurements. Checked directly and confirmed absent for every other model on this page: Qwen3.8-27B, Qwen3.8-2.4T-A95B, GLM-5.2, Kimi K3, and DeepSeek-V4-Pro's own model cards give architecture, precision, and (for DeepSeek) relative efficiency claims, but no absolute joules, GPU-hours, kWh, or CO2 figure. Neither Anthropic nor OpenAI publishes anything comparable for Claude Opus 5/Sonnet 5 or GPT-5.6 Sol/Terra/Luna. One third-party site, [Know Your Compute](https://www.knowyourcompute.com/models/llama-4-maverick/), estimates ≈0.60 Wh per query for Llama 4 Scout and ≈1.8 Wh for Maverick, but states explicitly that these are derived from hardware specs and API benchmarks, not Meta data, and should be read as an estimate, not a disclosure.

**MoE's active-parameter ratio reduces arithmetic per token, but it does not reliably predict measured energy, and one real benchmark shows it can go the wrong way.** DeepSeek's own model card states that DeepSeek-V4-Pro (1.6T total, 49B active) needs only 27% of the single-token inference FLOPs and 10% of the KV cache of its predecessor DeepSeek-V3.2 at a 1-million-token context, an architectural claim against DeepSeek's own prior model, not a dense-model comparison and not a joules figure. The [ML.Energy v3.0 leaderboard](https://ml.energy/blog/measurement/energy/diagnosing-inference-energy-consumption-with-the-mlenergy-leaderboard-v30/) (46 models, 7 tasks, H100 and B200 GPUs) gives the closest real cross-model measurement: Qwen 3 30B-A3B (MoE) uses 3.56x less energy per token than dense Qwen 3 32B on the same hardware, but Qwen 3 235B-A22B, despite activating a similar 22B parameters per token, consumes *more* energy than the dense 32B model, because its 235B total parameters require more GPUs to hold in memory, and that hardware footprint outweighs the compute saved by sparsity. Total parameter count still matters, not just active count. A second data point makes the same point more starkly: [EnergyLLM-Bench](https://openreview.net/pdf/03dfc5242cdec04c87b1c5d436fb275adfeafba9.pdf) measured Mixtral-8x7B (MoE, 2 of 8 experts active) at 271.44 J/token, versus 4.59 J/token for dense Mistral-7B and 0.80 J/token for GPT-2, an outcome driven by implementation and hardware configuration rather than a controlled, capability-matched comparison, but a clear demonstration that "fewer active parameters" is not a guarantee of lower measured energy.

**Quantization's energy benefit is real but batch-size-dependent, not a fixed percentage.** A benchmark of Llama 3 405B reported approximately 30% lower energy per token switching FP16 to FP8 under a heavy batched workload (45 kJ to 32 kJ for the same batch). But ML.Energy's controlled FP8-vs-BF16 comparison for Qwen 3 235B-A22B on H100 found the opposite at small batch sizes: at batch 8-16, FP8 used up to 56% *more* energy than BF16 (FP8 won 0 of 7 comparisons), because conversion and quantization overhead outweighs the format's throughput advantage until the workload is large enough to saturate the tensor cores. At batch 65-256, FP8 won 11 of 12 comparisons with a median 11% energy reduction. A low-concurrency chatbot and a high-throughput batch job on the identical model and GPU can therefore see opposite results from the same precision switch. No same-hardware, same-model measurement isolating INT4 or AWQ's energy effect (as opposed to memory footprint) was found; a separate low-bit precision study reports normalized figures of approximately 0.55x for NVFP4 and 0.34x for NVINT4 relative to its own baseline, but ties the result to specific kernels and hardware rather than a model-independent constant.

**No trustworthy, capability-matched, same-hardware joules-per-token ranking exists across GLM-5.2, DeepSeek-V4-Pro, Qwen3.8, Kimi K3, and GPT-5.6 together.** ML.Energy is the closest thing to a cross-family benchmark on this page's model list, but its published v3.0 results don't cover all of them on identical hardware and software, and task shape swamps model choice on its own: the same leaderboard shows a problem-solving task averaging 6,988 output tokens and 4,625 J per response, versus a text-conversation task averaging 717 tokens and 184 J, a 25x difference driven entirely by output length, not model efficiency. Any energy comparison across models that doesn't fix hardware, precision, batch size, and task shape is not measuring the model.

---

## Cloud API throughput: Claude vs GPT-5.6

OpenAI's GPT-5.6 family (launched July 9, 2026) ships in three durable capability tiers named after celestial bodies: **Sol** (flagship), **Terra** (balanced mid-tier), **Luna** (fast, cheap). All three are available in ChatGPT, Codex, and the API, and generally available on Amazon Bedrock. The Claude measurements below concern **Opus 5** and **Sonnet 5**. They are historical model-specific results, not measurements of Opus 5.5 or Fable 5.1. For current aliases, defaults, and prices, see [model selection](../ultimate-guide.md#25-model-selection--thinking-guide).

| Model | Typical throughput | Max-effort/benchmark throughput | Time to first token | Price ($/M tokens, in/out) |
|---|---|---|---|---|
| GPT-5.6 Sol | ≈70 tok/s (OpenRouter P50) | 74.3 tok/s (ArtificialAnalysis) | ≈138.6s in max reasoning mode | $5 / $30 |
| GPT-5.6 Terra | ≈58 tok/s (OpenRouter P50) | n/a | ≈2.48s | $2 / $12 (cut 20% from launch, effective July 30, 2026) |
| GPT-5.6 Luna | ≈112 tok/s (OpenRouter P50) | 140.7 tok/s (ArtificialAnalysis) | ≈150.7s in max reasoning mode | $0.20 / $1.20 (cut 80% from launch, effective July 30, 2026) |
| Claude Sonnet 5 | ≈75.9 tok/s (ArtificialAnalysis, max effort) | n/a | not published | $2 / $10 |
| Claude Opus 5 | **≈26 tok/s average** (LLM-Benchmarks production telemetry, min 5.3, max 60.9) | n/a | ≈2.87s | $5 / $25 (fast mode research preview: $10 / $50) |

Claude Opus 5's ≈26 tok/s average comes from production telemetry across real calls, not a single benchmark preset, a materially lower number than the ≈55-80 tok/s figures reported for Opus 5 under lighter-effort presets on other trackers. Anthropic optimizes Opus 5 for reasoning depth, not raw streaming speed.

On specialized hardware (Cerebras wafer-scale systems, not a standard cloud GPU), Sol reaches roughly **750 tok/s**, about 10x the typical cloud API rate. This confirms the throughput ceiling is set by deployment infrastructure and multi-tenant scheduling, not by the model's architecture alone.

Sources: [OpenRouter Sol](https://openrouter.ai/openai/gpt-5.6-sol), [OpenRouter Terra](https://openrouter.ai/openai/gpt-5.6-terra), [OpenRouter Luna](https://openrouter.ai/openai/gpt-5.6-luna), [ArtificialAnalysis Sol](https://artificialanalysis.ai/models/gpt-5-6-sol), [ArtificialAnalysis Luna](https://artificialanalysis.ai/models/gpt-5-6-luna), [ArtificialAnalysis Sonnet 5](https://artificialanalysis.ai/models/claude-sonnet-5), [LLM-Benchmarks Anthropic](https://llm-benchmarks.com/providers/anthropic), [OpenAI price-performance update](https://openai.com/index/advancing-the-price-performance-frontier-with-gpt-5-6/), [Cerebras](https://www.cerebras.ai/blog/getting-the-most-out-of-gpt-5-6-sol-terra-and-luna).

---

## Why cloud and local tokens/sec are not comparable

Comparing a cloud API's tokens/sec to a local GPU's tokens/sec is comparing a car's speed on a congested highway to the same car's speed on an empty road. Three concrete mechanisms cause the gap:

**Cloud time-to-first-token can include reasoning that is not streamed to the client.** Sol and Luna's 138-150 second TTFT figures under max-reasoning presets include internal computation before visible output. Local inference does not guarantee a millisecond-scale TTFT: prompt prefill grows with input length, a local reasoning model can still generate reasoning tokens, and weights may need to load or move between host and accelerator memory. Record prefill time and visible decode separately on both paths.

**Cloud infrastructure optimizes aggregate throughput across concurrent users, while a single-user local workstation can reserve the accelerator for one request.** Dynamic batching, shared queues, and paid priority tiers trade individual latency for total system utilization. A self-hosted service with several users reintroduces the same scheduling problem: each active sequence consumes KV cache, continuous batching changes latency and throughput, and requests can queue. The [LLM-D serving talk](https://youtube.com/watch?v=ZcpD1M0Wa8Q&t=899s) demonstrates the static-versus-continuous batching trade-off and later identifies queue size and KV-cache utilization as load-balancing inputs ([47:14](https://youtube.com/watch?v=ZcpD1M0Wa8Q&t=2834s)).

**Cloud frontier models and local models are not disclosed or configured on the same basis.** API providers do not publish enough detail to assert the deployed parameter count, quantization, batching policy, or accelerator topology for every request. A local deployment exposes those choices and commonly uses 4-8 bit quantized weights. The field observations above show the resulting spread: one laptop demo reported roughly 1,300 input tokens/sec but only 60-70 output tokens/sec, while the Framework Desktop talk reported 25-60 output tokens/sec on average. A cloud API's streamed output rate and a local benchmark only become comparable after model, task, context, concurrency, prefill, decode, and latency definitions are aligned.

**A per-session figure means nothing without its model architecture, hardware class and concurrency.** The published third-party results cited on this page, none of them reproduced here, put decode per session anywhere from 15-18 tok/s (dense Qwen3.8-27B on one GB10 shared by eight sessions) to 41 tok/s (MoE Qwen3.6-35B-A3B, same box, eight sessions), about 107 tok/s (MoE Qwen3-Coder-30B-A3B on one RTX PRO 6000 at ten short requests) and 200 tok/s (Revolut's tuned GLM-5.3 deployment on B200, see [the team sizing section](#sizing-self-hosted-inference-for-a-team)). A dense model rereads all its weights for every token, so it suffers most from slow, shared memory; a mixture-of-experts model reads only its active experts. Quoting "a local GPU does 15-20 tok/s" or "a GPU matches the cloud" without those three qualifiers is wrong in one direction or the other. For coding agents, the closer comparison is usually time to first token on a long context, not decode speed.

**Correction from an earlier version of this section**: it previously reported `llmfit system` on a MacBook Pro M5 Max showing "171 GB/s measured RAM bandwidth." That was wrong on both counts. Running the same command three times in a row on the same machine returns exactly 614.0 GB/s every time, zero variance, which is not what a live measurement looks like. `llmfit doctor`'s own hardware diagnostic confirms it: the detected system specs carry no bandwidth field at all. An independent write-up of the tool ([ModelFit's `llmfit` review](https://modelfit.io/blog/llmfit-find-best-llm-for-your-hardware/)) states the same thing directly: `llmfit` maintains a static bandwidth table keyed by chip name and backend, calibrated from public specs and community submissions, not a runtime probe of your machine. Apple's own published theoretical peak for M5 Max is 600-614 GB/s ([Apple Newsroom, Aug 2026](https://www.apple.com/newsroom/2026/08/apple-introduces-new-mac-studio-with-m5-max-and-m5-ultra/)).

A hand-written multi-threaded STREAM-style CPU benchmark on the same machine did produce a real, varying result: 164.7 GB/s median at 8 threads, low variance across repeated runs. Treat that as a floor, not a ceiling. Community STREAM benchmarks on a lower-spec M4 Max (546 GB/s theoretical, below the M5 Max's 600-614) reach 321-402 GB/s with an optimized, BLAS-backed, P-core-pinned implementation; a quick hand-written CPU loop on a faster chip undershooting that is a benchmark-quality artifact, not evidence the hardware is capped.

The more useful check turned out to be cross-referencing your own measured tokens/sec against community numbers for the same model on comparable hardware, rather than chasing an abstract bandwidth figure at all. On this same M5 Max, `Qwen3.6-35B-A3B-4bit` measured 71.5 tok/s mean decode throughput across the context sizes where a paired dense-model comparison ran cleanly. Community-reported figures for the near-identical Qwen 3.5 35B-A3B 4bit put an M4 Max (546 GB/s theoretical) at 55-70 tok/s and an M3 Ultra (800 GB/s theoretical) at 80-110 tok/s; 71.5 tok/s on a 600-614 GB/s chip sits exactly between those two, where the bandwidth gap predicts it should. Real, sustained bandwidth on your actual machine is still the number that predicts your actual tokens/sec. Measuring it credibly takes either a properly optimized micro-benchmark or, more practically, comparing your own tok/s against a same-model community reference, not a CLI tool's spec-sheet lookup.

---

## Decision diagram

```mermaid
flowchart TD
    A([Need to run a large LLM]) --> B{Data must stay on hardware you own?}

    B -->|Yes| C{Need over 70B or max quality?}
    B -->|No| D{Usage pattern?}

    C -->|Yes, up to 405B| E([Buy local: Mac Studio M5 Ultra or dual RTX PRO 6000])
    C -->|No, 70B fits| F([Buy local: RTX PRO 6000 or MacBook Pro M5 Max])

    D -->|Light or bursty| G([License a managed API: Claude or GPT-5.6])
    D -->|Sustained, 4-8h/day| H([Benchmark local purchase against GPU rental])
    D -->|Heavy, 24/7| I([Compare purchase, dedicated rental, and elastic cloud])

    style A fill:#F5E6D3,color:#333
    style B fill:#E87E2F,color:#fff
    style C fill:#E87E2F,color:#fff
    style D fill:#E87E2F,color:#fff
    style E fill:#7BC47F,color:#333
    style F fill:#7BC47F,color:#333
    style G fill:#6DB3F2,color:#fff
    style H fill:#6DB3F2,color:#fff
    style I fill:#6DB3F2,color:#fff

    click B href "#decision-framework" "Data sovereignty requirement"
    click C href "#what-actually-fits-named-models" "Model size vs quality"
    click D href "#one-year-cost-projections" "Usage pattern"
    click E href "#fourteen-comparable-hardware-configurations" "Buy: large local hardware"
    click F href "#fourteen-comparable-hardware-configurations" "Buy: single-GPU local hardware"
    click G href "#cloud-api-throughput-claude-vs-gpt-56" "License: managed API"
    click H href "#benchmark-protocol-before-you-buy" "Benchmark before deciding"
    click I href "#one-year-cost-projections" "Compare total cost"
```

<details>
<summary>ASCII version</summary>

```
Need to run a large LLM
└─ Data must stay on hardware you own?
   ├─ Yes → Need over 70B or max quality?
   │        ├─ Yes, up to 405B → BUY: Mac Studio M5 Ultra or dual RTX PRO 6000
   │        └─ No, 70B fits    → BUY: RTX PRO 6000 or MacBook Pro M5 Max
   └─ No  → Usage pattern?
            ├─ Light or bursty     → LICENSE: managed API (Claude or GPT-5.6)
            ├─ Sustained, 4-8h/day → BENCHMARK: local purchase against GPU rental
            └─ Heavy, 24/7         → COMPARE: purchase, dedicated rental, elastic cloud
```

</details>

## Decision framework

**Light or bursty usage, with no requirement to own the hardware**: start with a managed API (Claude, GPT-5.6) or a specialized inference provider. This avoids idle hardware and maintenance. Check model quality, data handling, and rate limits before comparing token prices alone.

For pay-as-you-go Claude, price your workload from the API usage counters before comparing it with local running costs. [Worked Claude API example with cache reads and writes](../ops/ai-unit-economics.md#pricing-a-claude-api-session-with-prompt-caching).

**Sustained usage, 4-8 hours a day**: benchmark the exact model locally and on the rental GPU. If the workload requires an H100-class accelerator, the hourly rental table gives a relevant starting point. If a 20-30B quantized model already meets the quality target on a Mac mini or workstation, the cheaper local system and the H100 are not comparable purchases. AWS's public on-demand prices remain a poor fit for the single-GPU workload modelled on this page, but existing enterprise commitments can change the effective price.

**Heavy or 24/7 usage**: compare a complete purchase TCO with dedicated and elastic rental. At high utilization, elastic hourly list-price spend can cross the hardware purchase price inside a year, but power, cooling, maintenance, availability, and resale value move the result. Hetzner's GEX131 is the counter-example in this snapshot: one year of its 96 GB Max-Q server costs less than the workstation card alone, while also providing a host system. Its lower power envelope means the workload still needs a direct performance test.

**Need genuinely huge models (up to ≈300-400B) locally**: the Mac Studio M5 Ultra 256 GB and dual RTX PRO 6000 Blackwell workstation 192 GB can hold DeepSeek-V4-Flash-0731's weights within the available 100-170 GB third-party estimates. The upper estimate leaves limited runtime and KV-cache headroom on 192 GB, so context and concurrency must be tested. Llama 4 Maverick's 205.7 GB estimate fits only on the 256 GB Mac Studio. GLM-5.2, DeepSeek-V4-Pro, and the multi-trillion-parameter MoE releases require CPU offload or hardware beyond the full-residency configurations covered here.

**Data must remain on hardware your organization owns**: managed APIs and rented cloud hardware do not meet that requirement. Buy local hardware sized and benchmarked against the actual model. If the requirement concerns region, operator access, encryption, or contractual control rather than hardware ownership, a dedicated or sovereign-cloud deployment may still qualify after a security and compliance review.

A practitioner account from two legacy-system RAG projects gives an adjacent example of that trade-off. Susanne Pieterse said both projects started with cloud APIs, then tested self-hosted Llama because the clients would not send private information to a public cloud. The self-hosted path worked, but was slower, less polished, and moved spend toward costly hardware. This is evidence that sovereignty can justify self-hosting despite weaker operating economics. It is not a coding-agent benchmark or a break-even calculation. Source: [Susanne Pieterse, "RAG in the wild," 09:38](https://www.youtube.com/watch?v=_Hbn-WhMiHA&t=578s), published 2026-04-08.

---

## Sizing self-hosted inference for a team

Everything above sizes hardware for one workload on one machine. A different question comes up whenever a company evaluates self-hosting to serve many developers running coding agents concurrently: how many concurrent sessions can a given GPU configuration actually carry, and does the math beat a per-seat subscription at that headcount? For context on the subscription side of that comparison, see [Subscription Strategy at Team Scale](../ops/subscription-strategy.md).

**Concurrency, not single-stream speed, is what a shared deployment needs.** A single interactive user rarely saturates a GPU; the economics of shared inference come from serving many requests in the same batch. The GeneralCompute rows below used vLLM 0.8.x, FP8 Llama 3.1 models, prefix caching, 1,024-token inputs, 256-token outputs, and on-demand H100s priced at $2.99/hour. The 671B row comes from a separate 4-bit, 8xH100 analysis. These are different workloads, not one comparable leaderboard. Sources: [GeneralCompute methodology](https://www.generalcompute.com/blog/generalcompute-vs-vllm-throughput-latency-and-cost-benchmarks) and [Developers Digest break-even analysis](https://www.developersdigest.tech/blog/self-hosting-open-weights-models-break-even-math), verified 2026-08-30.

| Model | Hardware | Concurrency | Aggregate throughput | Per-request throughput | P99 TTFT |
|---|---|---|---|---|---|
| Llama 8B | 1x H100 | 64 | n/a | 48 tok/s | 890 ms |
| Llama 8B | 1x H100 | 256 | ≈11,200 tok/s | n/a | n/a |
| Llama 70B | 4x H100 | 64 | n/a | 22 tok/s | 2,400 ms |
| Llama 70B | 4x H100 | 256 | ≈3,400 tok/s | n/a | n/a |
| 671B MoE (DeepSeek-class), 4-bit | 8x H100 | ~100 | ≈620 tok/s | ≈33 tok/s (single-stream) | not reported |

Sources: [GeneralCompute vLLM benchmarks](https://www.generalcompute.com/blog/generalcompute-vs-vllm-throughput-latency-and-cost-benchmarks) for the Llama rows, [Developers Digest break-even analysis](https://www.developersdigest.tech/blog/self-hosting-open-weights-models-break-even-math) for the 671B MoE row. GeneralCompute sells the managed service used as the comparison and explicitly discloses that conflict. These are third-party benchmarks on specific hardware and quantization settings, not a guarantee of what any given deployment will reproduce.

Read the per-request throughput column alongside TTFT, not as a substitute for it. A coding agent experiences both the wait for the first token and the time per generated token across a sequence of dependent calls. Neither number says whether an 8B or 70B open model is capable enough for the target coding tasks. The deployment must satisfy a task-success gate and latency objectives before its aggregate throughput can support a business case.

**Mistral's Devstral paths have different operating shapes.** Vibe is the managed workforce product, Devstral can be consumed through Mistral's API, and the open-weight models can be deployed privately. Mistral's Devstral 2 launch guidance recommends at least four H100-class GPUs for the larger model, while Devstral Small 2 targets a single GPU and can run on some consumer systems or CPU-only configurations. That is a model-fit starting point, not a concurrency result for a development organization. The smaller deployment must still clear the same coding-task quality gate, and the four-H100 deployment still needs measured batching, latency, availability, and loaded operations cost. Sources: [Mistral, Devstral 2 and Vibe CLI](https://mistral.ai/news/devstral-2-vibe-cli/) and [Mistral Vibe 2.0](https://mistral.ai/news/mistral-vibe-2-0/), verified 2026-08-31. Compare the three Mistral purchasing paths in the [300-engineer provider exercise](../ops/subscription-strategy.md#exercise-choose-a-provider-portfolio-for-300-engineers).

The January 2026 launch price listed Devstral 2 at $0.40 per million input tokens and $2.00 per million output tokens, and Devstral Small 2 at $0.10 and $0.30. Record those as a dated launch snapshot, not a current quote. Before calculating break-even, recheck the active model identifier, license, API rate, regional processing path, and private-deployment contract. A French provider and EU-default hosting do not establish that every optional feature or subprocessor remains inside France or the EU; the [subscription exercise](../ops/subscription-strategy.md#exercise-choose-a-provider-portfolio-for-300-engineers) carries that control test.

**Large 4 changes the API comparator, not the measured self-hosting baseline.** On 2026-10-06 Mistral lists sale rates of $0.68 input, $0.07 cached input, and $2.09 output per million tokens, with original rates of $1.36 / $0.14 / $4.18. Use both cases in a sensitivity calculation; no sale end date was found. The [reference workload](../ops/llm-market-snapshot.md#5-cost-of-one-reference-workload) costs $4.68 at sale rates or $9.35 at original rates under its hypothetical cache assumptions. Neither the Devstral four-H100 guidance nor the 671B eight-H100 example below establishes Large 4's hardware needs, concurrency, or break-even point. Source: [Mistral inference pricing](https://docs.mistral.ai/inference/pricing).

![Mistral Vibe, the Devstral API, and open-weight Devstral compared as managed workforce, metered service, and private inference paths behind shared quality, sovereignty, concurrency, latency, and loaded-cost gates](../images/mistral-deployment-paths.webp)

**The break-even math, worked through for one frontier-scale case.** The Developers Digest analysis models a 671B-parameter MoE model (DeepSeek-class) rented as an 8xH100 node at an all-in fixed cost of about $16,000/month and finds:

| Utilization | Output tokens/month | Cost per 1M output tokens |
|---|---|---|
| 100% | ≈1.6B | ≈$10 |
| 50% | ≈800M | ≈$20 |
| 20% | ≈320M | ≈$50 |
| 5% | ≈80M | ≈$200 |

The source's June 2026 comparison used DeepSeek V4 Pro at $0.87 per 1M output tokens. At that price, ≈$10 self-hosted was correctly more than 11 times the hosted API price. That comparator has moved. DeepSeek now lists V4 Pro output at $1.98 off-peak and $3.96 peak per 1M tokens. Holding the source's self-host estimate fixed produces a current gap of about 5.1 times off-peak or 2.5 times peak:

| Hosted comparator | Hosted output price / 1M tokens | ≈$10 self-host multiple |
|---|---:|---:|
| DeepSeek V4 Pro, June 2026 snapshot | $0.87 | >11x |
| DeepSeek V4 Pro, current off-peak | $1.98 | ≈5.1x |
| DeepSeek V4 Pro, current peak | $3.96 | ≈2.5x |

Sources: [Developers Digest June break-even analysis](https://www.developersdigest.tech/blog/self-hosting-open-weights-models-break-even-math) and [DeepSeek Models and Pricing](https://api-docs.deepseek.com/quick_start/pricing/), verified 2026-08-30. DeepSeek states that prices may change, so the business case must record the comparison date rather than carry one multiple forward indefinitely.

The Developers Digest source says this deployment pencils out only when sustained volume fills the batch, the API being replaced is premium-priced rather than a cheap open-weight host, and operations cost is amortized across that volume. Its closing rule of thumb is roughly 50 to 100 concurrent requests in flight most of the time. Keep that threshold scoped to this 671B-class, 4-bit, 8xH100 scenario.

**Ops cost is not optional overhead, it is a line in the same comparison.** The same analysis adds $5,000 to $15,000/month of loaded engineer time for running the deployment (capacity planning, upgrades, incident response), on top of GPU rental or purchase. A break-even calculation that stops at GPU-hours understates the real cost by that amount.

**Published serving research shows why one concurrency threshold is not portable.** The vLLM paper reports 2 to 4 times higher throughput than its evaluated baselines at the same latency and says the improvement grows with longer sequences, larger models, and more complex decoding. Its evaluation used synthetic arrival processes derived from ShareGPT and Alpaca rather than coding-agent production traffic. DistServe measures *goodput*, the request rate that stays within TTFT and time-per-output-token objectives, and reports up to 7.4 times more requests or 12.6 times tighter SLOs than its evaluated state of the art. Splitwise reports a phase-split cluster design with 1.4 times higher throughput at 20% lower cost than its baseline. These results use different models, hardware, workloads, and baselines, so none predicts the exact savings for this guide's H100 examples. Together they show that prompt length, output length, latency objectives, and serving topology can move capacity and cost materially. Sources: [Kwon et al., PagedAttention and vLLM](https://arxiv.org/pdf/2309.06180), PDF pp. 1-2 and Section 6, pp. 9-12; [Zhong et al., DistServe](https://www.usenix.org/system/files/osdi24-zhong-yinmin.pdf), OSDI 2024 proceedings pp. 193-194 and Section 6, pp. 201-205; and [Patel et al., Splitwise](https://arxiv.org/pdf/2311.18677), PDF pp. 1-2 and evaluation pp. 8-12.

**Agent workloads make scheduler choice another sizing variable.** Agentix, published at NSDI 2026, schedules dependent LLM calls as programs rather than independent requests. Across ShareGPT, BFCL, LATS, and a mixed workload, it reported 4 to 15 times the program throughput of vLLM at the same program-level token latency. The evaluation used Poisson arrivals synthesized from benchmark programs, one homogeneous node with eight A100-SXM4-80GB GPUs, and vLLM 0.6.1. It reported no coding-task quality or cost comparison. The result shows that a request-level vLLM benchmark may misstate agent capacity; it does not supply a production multiplier or a GPU count for 300 engineers. Source: [Luo et al., Agentix](https://www.usenix.org/system/files/nsdi26-luo.pdf), NSDI 2026 proceedings pp. 2451-2454, Sections 6.1-6.4 and Figures 11-18.

**Commodity networking is a real counterexample to assuming that serving gains require a premium fabric.** EcoServe, published at OSDI 2026, evaluated Llama-30B, CodeLlama2-34B, and Qwen2-72B across L20, A800, and H100 clusters. Its primary L20 cluster used 10 Gbps Ethernet, and its 32-GPU result reported goodput improvements of 1.96 to 2.51 times across four comparisons with vLLM, Sarathi, DistServe, and MoonCake. The detailed evaluation reports different margins by model, SLO, and cluster; it also notes that the evaluated DistServe prototype was unmaintained and that some baseline cases could not meet the target SLO. The result is evidence that architecture can change the crossover on commodity infrastructure, not a transferable multiplier. Source: [Du et al., Efficient LLM Serving on Commodity GPU Clusters](https://www.usenix.org/system/files/osdi26-du.pdf), OSDI 2026 proceedings pp. 1787-1790 and Section 4, pp. 1794-1799.

ThunderServe supplies a second hardware and network counterexample. Its MLSys 2025 evaluation served LLaMA-30B on 32 heterogeneous cloud GPUs and reported up to 2.1 times, with a 1.7 times average, higher throughput than its same-budget baselines. In a separate 4xA40 plus 4xRTX 3090 Ti test, the non-disaggregated baseline delivered 1,610 tokens/s, ThunderServe delivered 3,292 tokens/s over 40 Gbps, and its 5 Gbps placement still delivered 2,196 tokens/s. The 4-bit result compresses KV-cache transfers, not model weights. Prices came from a dated Vast.ai snapshot, arrivals replayed Azure coding and conversation traces through a Poisson process, and the paper did not test coding-task quality, redundancy, or operator labor. This moves a hardware crossover under the tested workload but does not establish economic parity with a frontier hosted model. Source: [Jiang et al., ThunderServe](https://proceedings.mlsys.org/paper_files/paper/2025/file/c2a0e26dd9ee7d57e92bb1c24b39659a-Paper-Conference.pdf), PDF pp. 8-10 and 16-17, Figures 7-12 and 16, and Tables 5-8.

**Energy savings do not translate directly into equal cost savings.** DynamoLLM's HPCA 2025 evaluation reported 57%, 42%, and 15% lower energy than its SinglePool baseline under synthetic low, medium, and high loads. In a week-long simulation driven by production conversation and coding traces, the average server count fell from 40 to 24.6, saving a modeled $1,362.70 per hour in GPU rental while the associated electricity saving was only $4.40 per hour. The study models serving infrastructure and excludes operator labor. It supports load-aware elasticity and shows that idle GPU rent can dominate electricity, but its H100 trace simulation is not a self-hosting quote for one development team. Source: [Stojkovic et al., DynamoLLM](https://iacoma.cs.uiuc.edu/iacoma-papers/hpca25_2.pdf), PDF pp. 10-11, Figures 13-17.

**Long-running production evidence supports tracing demand before buying hardware.** OpenTela is an OSDI 2026 operational-systems paper about a heterogeneous, multi-institution research service, not a coding-agent cost study. Its deployment nevertheless provides a stronger workload witness than a synthetic benchmark: more than 22 months, 13 million requests, 15 billion tokens, 142 models, and over 1,000 researchers, with an anonymized trace covering July 2024 through October 2025. The system needed authentication, usage tracking, routing, service discovery, health monitoring, load balancing, and node lifecycle management in addition to inference engines. Those functions belong in a self-hosting cost model even when existing HPC capacity makes GPU acquisition look cheap. Source: [Yao et al., OpenTela](https://www.usenix.org/system/files/osdi26-yao.pdf), OSDI 2026 proceedings pp. 1821-1822 and Section 6, pp. 1829-1833.

**Coding-agent demand also varies within the same task.** A 2026 preprint analyzing trajectories from eight frontier models on SWE-bench Verified found up to 30 times variation in token use across repeated runs of one task, with input tokens driving overall cost and higher token use not implying higher accuracy. A second preprint ran 2,700 trials on five tasks with one model and found that cutting a full specification to a bare user story increased pooled token spend by 29.7%, while identical configurations retained a 1.34 times median run-to-run spread. Both are benchmark studies rather than production telemetry, and the second study's one-model, five-task design is a material limitation. Together they rule out sizing a fleet from seat count, one prompt, or average output tokens alone. Sources: [Bai et al., How Do AI Agents Spend Your Money?](https://arxiv.org/pdf/2604.22750), PDF pp. 1-6 and 10-12; and [Smékal, Can your AI agent be cheaper?](https://arxiv.org/pdf/2608.25399), PDF pp. 3-6 and 9-10.

**Observed coding-agent traces show which parts of that distribution matter for serving.** TraceLab covers 4,265 Claude Code and Codex sessions from 43 developers across eight months. The median step reads 126,180 prefix tokens for Claude or 115,584 for Codex while producing 252 or 184 output tokens, respectively. Its token-weighted prefix cache-hit rate is 95.7%, yet cache misses cause 3.8 times more prefill tokens than genuinely new input alone would require. A separate GitHub Copilot trace covers one week in June 2026, 13.5 million sessions, and 3.2 million US users. It reports a 50 times range in per-turn token consumption across five user archetypes, shallow LLM concurrency among turns that overlap (median 1.15, P90 1.4), and tool failures in 9% of turns that can amplify compute by up to 4 times through retry loops. TraceLab reconstructs cost from API list prices and does not measure task acceptance; the Copilot paper anonymizes models and discloses neither GPU infrastructure nor serving cost. These traces support session-level cache, prefill, failure, and percentile modeling, but neither provides a GPU count or a hosted versus self-hosted break-even. Sources: [Zhu et al., TraceLab](https://arxiv.org/pdf/2606.30560), PDF pp. 1-6 and 11-13, Tables 1, 5, 8, and 11; and [Liu et al., Agentic Coding in the Wild](https://arxiv.org/pdf/2608.00101), PDF pp. 1-6 and 15-16, Tables 1, 3, and 7 and Figure 7.

A practitioner experiment shows why the pilot must replay the agent's exact message pattern. In a local coding-agent setup using llama.cpp, the speakers found that a timestamped header changed on every message and invalidated the KV cache. They estimated the resulting performance drop at about 95%. The same talk notes that each concurrent user adds a separate KV cache, but provides no user count, throughput, TTFT, hardware result, or benchmark artifact. Treat the percentage as an incident estimate specific to that integration, not a llama.cpp or vLLM constant. Test stable prefixes, real context lengths, concurrent sessions, cache eviction, TTFT, time per output token, and queue depth before sizing the deployment. Source: [Maestri and Soldano, "Running Your Coding Agent Locally", 31:58](https://www.youtube.com/watch?v=DXEsG3Vo6F4&t=1918s) and [41:58](https://www.youtube.com/watch?v=DXEsG3Vo6F4&t=2518s), Devoxx, published 2026-04-01.

**A published self-hosting case: Revolut.** At AI Engineer NYC on October 13, 2026, Revolut's head of AI operations described moving coding agents from Claude Code and Codex as defaults to a self-hosted open-weight model. The figures below come from the livestream's automatic captions, not from the slides, and were read on November 4, 2026 ([AI Engineer NYC livestream, talk from 5:36:58](https://www.youtube.com/watch?v=akEqiXFo3GM&t=20218s)):

| What the talk says | Timestamp |
|---|---|
| Before: engineers spending "a [thousand] a month, 10,000 a month with not so much ROI", so Claude Code launched with strict budget limits and showed little effect on lead time | [5:39:34](https://www.youtube.com/watch?v=akEqiXFo3GM&t=20374s) |
| After self-hosting GLM (5.1 from April 2026): 60% shorter coding time and 70% shorter lead time on a 2,000-engineer sample. The model change and the removal of token limits happened together, so the talk does not separate them | [5:38:01](https://www.youtube.com/watch?v=akEqiXFo3GM&t=20281s), [5:40:06](https://www.youtube.com/watch?v=akEqiXFo3GM&t=20406s) |
| Frontier models stay available "as exception" | [5:40:36](https://www.youtube.com/watch?v=akEqiXFo3GM&t=20436s) |
| "So to serve 2,000 engineers, we roughly need 56 B200", for GLM 5.3, in the organizer's timestamped transcript ([AI Engineer, talk page, 5:41:18](https://ai.engineer/nyc/2026/talks/revolut)). The livestream's automatic captions read "200" | [5:41:08](https://www.youtube.com/watch?v=akEqiXFo3GM&t=20468s) |
| Target under 3 s time to first token, complaints past 5 s; 200 tok/s interactivity during the day, 800 tok/s after hours | [5:41:08](https://www.youtube.com/watch?v=akEqiXFo3GM&t=20468s) to [5:42:11](https://www.youtube.com/watch?v=akEqiXFo3GM&t=20531s) |
| "Blended cost of token is 30 cents per million", an invoice one tenth of the previous one | [5:42:11](https://www.youtube.com/watch?v=akEqiXFo3GM&t=20531s) |
| Same 56 GPUs, from about 3 to over 7 requests per second, time to first token from over 10 s to about 1.6 s, through tuning only. The speaker sums it up as "88% improvement in performance for 76% increased demand". The organizer's summary, not the transcript, gives 14.26 s to 1.68 s; "about 3 to over 7" requests per second is more than the 76% the slide caption reports, and the page does not reconcile the two | [5:42:43](https://www.youtube.com/watch?v=akEqiXFo3GM&t=20563s) |
| Settings: 256K context cap ("long context is a scam"), NVFP4 weights, tensor parallel 8 rather than 4 for KV-cache room, above 90% cache hit rate, speculative decoding | [5:43:43](https://www.youtube.com/watch?v=akEqiXFo3GM&t=20623s) to [5:44:46](https://www.youtube.com/watch?v=akEqiXFo3GM&t=20686s) |
| Regulated EU bank: weights hosted outside China, a sandbox with a human in the loop so the regulator does not treat the agents as autonomous, OpenTelemetry for incidents | [5:46:20](https://www.youtube.com/watch?v=akEqiXFo3GM&t=20780s) to [5:47:55](https://www.youtube.com/watch?v=akEqiXFo3GM&t=20875s) |

What transfers to a smaller organization: the sandbox story for the regulator, the context cap, cache hit rate as a tracked metric, and frontier models kept as an exception. What does not transfer is the scale. At the AWS Paris Capacity Block price above, 56 B200 cost about $580,000 a month, roughly $290 per engineer over 2,000 people. Revolut owns or rents its capacity on terms the talk does not disclose.

**Concurrency per developer, as a working hypothesis.** Seats are not concurrent requests, but agentic developers do run several sessions at once. My own working hypothesis, not a measurement of any organization: two to three parallel sessions for a regular developer after a few months of agent use, five to six for a power user, and fifteen to thirty for a heavy user like me (26 concurrent agents at the 95th percentile and 67 at the peak in the week measured in the [worked example](#worked-example-what-i-am-weighing-in-october-2026)). For 100 developers with 10 to 15% power users and up to two heavy users, that gives 230 to 400 open sessions at peak. Not all of them generate at the same moment: the GitHub Copilot trace above reports a median LLM concurrency of 1.15 among turns that overlap. Size the pilot against both numbers.

**What this means for a 300-engineer organization:** do not translate 300 seats into 300 concurrent requests, and do not treat 50 to 100 concurrent requests as a universal break-even. Run a representative pilot and retain the arrival trace, session and turn percentiles, specification variant, thinking effort, prompt and output lengths, cache-hit and eviction behavior, tool-failure and retry rates, simultaneous calls per task, TTFT and time-per-output-token objectives, accepted-task rate, cost per accepted task, and GPU utilization. Include service discovery, routing, monitoring, failover, upgrades, and operator time in the same model. Compare hosted and self-hosted options at the same task-success and latency gates. The 8xH100 case above remains evidence that bursty developer traffic can leave expensive capacity idle, while the systems and operational papers show that workload shape and serving architecture can move the crossover.

---

## One machine for a small team

The section above sizes GPU clusters. Many teams ask a smaller question first: can one desktop serve four or five people? Measured results say it depends on whether the requests overlap and which server software batches them.

| Setup | Concurrency | Result | Source |
|---|---|---|---|
| Strix Halo laptop (HP ZBook Ultra G1a), llama.cpp | 1 → 4 requests | 47.1 tok/s **in total** for four simultaneous requests, which the authors describe as less than a single user got alone (the model is not named next to that figure; for scale, gpt-oss-20b ran at 76.1 tok/s for one user on Vulkan RADV) | [Petronella, Sept 27, 2026](https://petronellatech.com/blog/dgx-spark-vs-strix-halo-vs-gorgon-halo-local-llm-benchmarks/) |
| DGX Spark, SGLang, Qwen3.8-27B NVFP4 | 16 streams | 227.6 tok/s aggregate (≈14 tok/s per stream), community result | Cited in [HAOyezi's benchmark repo](https://github.com/HAOyezi/qwen38-27b-dgx-spark-benchmarks) from MiaAI-Lab |
| DGX Spark, vLLM FP8 + DSpark, Qwen3.8-27B | 8 streams | 208.7 tok/s aggregate, community result | Same repo, citing 0xBakeer |
| DGX Spark, vLLM ≈0.26 with MTP (2 tokens), `unsloth/Qwen3.6-35B-A3B-NVFP4` | 1 → 8 streams | 95.1 tok/s for one stream; 317.0 tok/s aggregate at 8 (41.1 per stream), 500 completion tokens, prompt size not stated, community result | [MiaAI-Lab](https://github.com/MiaAI-Lab/Unsloth-Qwen3.6-35b-NVFP4-DGX-Spark), re-read Oct 24, 2026 |
| DGX Spark, vLLM 0.27.2 with DSpark (K=8), Qwen3.6-35B-A3B NVFP4 | 1 → 8 streams | Agent/tool task: 103.1 tok/s for one stream, 232.7 at 4, 309.8 aggregate at 8; prompt size not stated, result files dated August 15, 2026 | [sojufx recipe](https://github.com/sojufx/Qwen3.6-35B-NVFP4-DGX-Spark-Recipe) |
| DGX Spark, vLLM with MTP, Qwen3.6-35B-A3B NVFP4 (vision build) | 1 → 8 streams, ≈20K-token prompt each | 52 tok/s for one stream; 231 tok/s aggregate at 8 (33 per request), time to first token ≈25 s at 8 against ≈5 s at 1 | [frischeDaten card](https://huggingface.co/frischeDaten/Qwen3.6-VL-35B-A3B-NVFP4-DGX-Spark-VisionSafe) |
| MacBook Pro M5 Max 128 GB, `Qwen3.6-35B-A3B-8bit`, ≈8K shared prefix | 5 streams | 173.6 tok/s aggregate with `mlx-lm` (≈40 per stream); 98.2 with oMLX 0.6.4 on the same prompt, see [several sessions on one Mac](#several-sessions-on-one-mac-the-throughput-is-shared) | [jundot/omlx#3348](https://github.com/jundot/omlx/issues/3348) |
| Mac Studio M5 Ultra 512 GB, DeepSeek V4.1 Flash, Pi | 2 to 4 staggered agents | 2/2 clean solves at two agents. Separate groups solved 2/3 and 3/4, against all tasks solved sequentially. | [l8w8 runs](#what-to-measure-at-five-and-ten-agents) |
| Mac Studio M5 Ultra 512 GB, oMLX | Ten agents with contexts up to roughly 250K each, reported | Capacity demo with slowdown and agents taking turns under load; no per-agent p95 TTFT or controlled task-success result established here | [IndyDevDan, December 7, 2026, 07:00](https://www.youtube.com/watch?v=NiFJ-ooQJIo&t=420s) and [15:00](https://www.youtube.com/watch?v=NiFJ-ooQJIo&t=900s), automatic captions reviewed December 10 |

Three practical consequences:

- **Sequential sharing is the easy case.** If team members take turns, one machine with a 27-35B quantized model can serve several people; each request still gets single-user speed.
- **Parallel agents are the hard case.** Five agents with their own long contexts share one memory bus and one KV-cache budget. Use a server that batches (vLLM, SGLang, or an MLX server with batching) and measure aggregate and per-user throughput at the real concurrency before promising response times.
- **One machine is one point of failure.** Plan a fallback (a second box or a hosted API) if the team depends on it, and keep the [benchmark protocol](#benchmark-protocol-before-you-buy) results so the comparison can be rerun.

**Buying vs leasing vs renting, in monthly terms.** Apple Upgrade leases a Mac Studio from $48.99/month (M5 Max) or $110.10/month (M5 Ultra) over 36 months, excluding tax ([Apple, September 22, 2026](https://www.apple.com/newsroom/2026/09/the-new-mac-mini-and-mac-studio-are-available-today/)). A one-H100 rental at the [hourly rates above](#cloud-gpu-rental-pricing) costs roughly $120-180 a month at two hours a day and $1,460-2,200 a month at 24/7. These are not equivalent machines: the H100 serves larger models and more concurrent requests, and the local box adds setup, maintenance and power that the lease price excludes. Compare them only after the same model passes the same task and latency gates on both.

---

### A 512 GB Mac Studio: capacity is not task throughput

In his December 7 video, IndyDevDan reports a $26,000 M5 Ultra Mac Studio with 512 GB of unified memory, ten local coding agents with contexts up to roughly 250K tokens each, and a workload orchestrator spanning several Macs. Around [15:00](https://www.youtube.com/watch?v=NiFJ-ooQJIo&t=900s), he explicitly observes slower generation and agents taking turns. The [07:00-08:15 capacity demonstration](https://www.youtube.com/watch?v=NiFJ-ooQJIo&t=420s) shows why memory headroom matters. It does not establish ten simultaneous decode streams at single-agent speed.

At [23:15-26:59](https://www.youtube.com/watch?v=NiFJ-ooQJIo&t=1395s), he projects a 28-year payback for one agent and 4.3 years for ten agents running continuously, including electricity in his calculation. He says token economics alone are not a sufficient reason to buy. His later argument is ownership and future model capability, while retaining frontier APIs for difficult work. These are speaker-reported observations and projections, read from automatic captions on December 10, 2026. No controlled task-success or per-agent p95 TTFT result was established by this review. A larger context budget is not a measured improvement in accepted tasks per hour.

### Separate the agent host from inference

A configuration worth testing is a smaller Mac Studio hosting the agent processes, worktrees, CI and orchestration, with a dedicated Linux/CUDA machine serving a compatible model through vLLM over the LAN. Compare it with a single large-memory Studio running both the factory and MLX inference. This is a proposed comparison, not a measured ROI advantage for CUDA. An MLX server can also batch requests, and a GPU tower with less accelerator memory can lose the ability to keep the target model and long contexts resident.

Keep the inference API between the hosts distinct from model sharding: sending prompts and responses over the LAN does not pool GPU VRAM with the Mac's unified memory. If weights or experts must be offloaded, measure that configuration separately. Do not compare a smaller, faster model on CUDA with a larger model on MLX without first checking task quality.

| Compare on both configurations | Record |
|---|---|
| Same tasks, context lengths and acceptance tests | Exact checkpoint, quantization, engine version, reasoning and speculative-decoding settings, success rate, retries and frontier fallbacks |
| 1, 5 and 10 active agent sessions | Actual simultaneous inference requests and arrival times, not just open terminals |
| Cold and warm prefix caches | Per-request p50/p95 TTFT, time per output token, prefill/decode separately, queue wait and cache eviction or recomputation |
| Useful throughput | Tasks passing the same acceptance tests per elapsed hour, alongside aggregate and per-request token throughput |
| Whole-system memory and cost | Resident weights, KV-cache peak, CI peak, any offload, wall power for both hosts, purchase, maintenance and measured utilization |

Measure latency from the agent's request through the LAN endpoint so routing overhead and failures remain in the comparison. A gateway is part of the test if one is deployed. Include its logs and any cloud fallback in the data-handling boundary.

For ROI, count the paid API usage that disappears after cache discounts and retained subscriptions. Generating tokens valued at an API's list price is not the same as lowering an invoice. A fully local requirement may justify additional cost, but it does not demonstrate a faster payback. Use the existing [benchmark protocol](#benchmark-protocol-before-you-buy) and [team-sizing acceptance gates](#sizing-self-hosted-inference-for-a-team) before choosing a machine.

---

## Worked example: what I am weighing in October 2026

This is the October purchasing scenario. Its rates, charts and hardware preference describe that comparison. For a new purchase, check the [December cost comparison](#local-and-cloud-costs-at-five-to-ten-sessions) and run the [hybrid workflow test](#test-the-hybrid-workflow-before-buying).

This section is my own case, as the author of this guide, written while I am deciding. It applies the method of this page to one real workload instead of a generic one. Treat the conclusion as one data point, not a recommendation for your setup.

**What I measured and what I did not.** My workload, my cloud speeds per call and the Copilot repricing below come from my own logs. Every local throughput figure in this section, single-session or multi-session, comes from someone else: published benchmarks, model cards, community recipes and user reports, each linked where it appears. I have not run a GB10, a Mac Studio M5 Ultra or an RTX PRO 6000 with several agents, and none of those numbers has been reproduced on my side. The only local decode figure on this page that I measured myself is a single-session run on my MacBook M5 Max (71.5 tok/s, in [why cloud and local tokens/sec are not comparable](#why-cloud-and-local-tokenssec-are-not-comparable)).

**The workload.** My local Claude Code and Codex logs for the seven days to October 21, 2026 add up to about 511 million uncached input and output tokens, plus 18.3 billion cache reads (a 97.5% cache-hit rate). Counting a session as active when it logged an event in the previous five minutes, I ran 26 agents at the same time at the 95th percentile and 67 at the peak. Measured the same way since mid-August 2026, leaving out one workflow fan-out whose agents lived about two seconds, the highest peaks were 42 main sessions (September 5) and 89 agents (September 27), so that week is typical rather than the maximum. Averaged over its active minutes, an implementation session needs about 108 tok/s of uncached prompt and 15 tok/s of output. These figures come from my own logs and are not published; the method (deduplicated `usage` per Claude message, cumulative `token_count` deltas for Codex) is reproducible on yours.

**The constraint.** A client engagement asks for 5 to 10 parallel sessions with everything kept local, on a Unix system, against a budget of about €1,000 a month that was planned for API usage. I already own a MacBook Pro M5 Max with 128 GB, so the question is what to buy alongside it.

**What the cloud gives me today.** Dividing each call's output tokens by the time between request and end of response (calls of 200 output tokens or more, seven days to October 22, 2026) gives these medians: Claude Haiku 5.5 171 tok/s, Sonnet 5.5 83, Opus 5.5 76, GPT-6 Sol 55, GPT-6.1 Sol 37, GPT-6 Astra 30. They include queueing, prefill and time to first token, so pure decode is faster; Codex counts reasoning tokens as output.

**Why the hosted API estimate exceeded the October budget.** In my logs, cache reads were 39.4 times the uncached input, so one session sent about 4,400 input tokens per second. The October chart reports the estimates used at the time. See the [December simulation](#local-and-cloud-costs-at-five-to-ten-sessions) for the recomputed costs with 176 hours of usage per session, including both input and output tokens. Using only uncached input in the October estimate understated charges at full input rates.

**October 2026 case study.** This edition includes the November 3 price recheck. Both Mac Studio M5 Ultra prices in the chart are for 4 TB SSD configurations on the French Apple Education Store. The six-month GB10 payback assumes the purchase replaces €1,000 per month in actual API spend.

[![October 2026 purchase scenario, November 3 edition. French prices excluding VAT: GB10 €5,596, M5 Ultra with 4 TB SSD at education pricing €10,709 for 256 GB or €20,197 for 512 GB, RTX PRO 6000 from €21,990. The Scaleway API estimate was €2,100 to €7,060 per month. The six-month GB10 payback assumes €1,000 per month in API spend actually avoided.](../images/local-vs-cloud-worked-example-purchase.webp)](../images/local-vs-cloud-worked-example-purchase.webp)

| Option (French prices, excl. VAT) | Purchase | Monthly over 3 years | Simple payback, only if €1,000/month of API spend disappears | OS |
|---|---|---|---|---|
| GB10 128 GB: Dell Pro Max with GB10, 2 TB | €5,595.52 ([Dell France](https://www.dell.com/fr-fr/shop/desktop-computers/spd/dellpromaxwithgb10fcm1253), Nov 3; €5,608.52 on Oct 22) | ≈€164 | ≈6 months | NVIDIA DGX OS 7 (Linux), no Windows option |
| Mac Studio M5 Ultra 256 GB, 1 TB | €10,357.50 ([LDLC.pro](https://www.ldlc.pro/fiche/PB00760889.html), "+ de 15 jours") | ≈€297 | ≈10 months | macOS |
| Mac Studio M5 Ultra 256 GB, 4 TB, Apple education price | €10,709.17 (€12,851 incl. VAT, apple.com/fr education store) | ≈€306 | ≈11 months | macOS |
| Mac Studio M5 Ultra 512 GB, 4 TB, Apple education price | €20,197 (€24,236 incl. VAT, apple.com/fr education store) | ≈€570 | ≈20 months | macOS |
| RTX PRO 6000 Max-Q workstation, 128 GB ECC | from €21,990, final price on quote ([Happy Mining](https://happymining.fr/products/station-ia-threadripper-rtx-pro-6000)) | ≈€631 | ≈22 months | Ubuntu LTS |

The Dell, LDLC and Happy Mining listings were first read on October 22, 2026. Dell and LDLC were reread on November 3, 2026: Dell had moved to €5,595.52, LDLC was unchanged. The two Apple rows come from the French Apple Education Store on November 3, 2026, which quoted 13 to 15 weeks before shipping for both 36-core CPU and 80-core GPU configurations. Their excluding-VAT figures use 20% VAT. The two historical 256 GB prices refer to different offers: LDLC Pro with a 1 TB SSD and Apple Education with a 4 TB SSD and eligibility requirements. The [December snapshot](#french-hardware-prices-on-december-30-2026) gives the later standard 4 TB price.

The monthly column adds electricity at €0.1624/kWh excluding VAT ([Selectra, EDF Tarif Bleu Pro, updated October 8, 2026](https://entreprises.selectra.info/energie/fournisseurs/edf)) for 176 active hours and 544 idle hours a month, with assumed draws of 200 W / 30 W (GB10), 250 W / 20 W (Mac Studio) and 450 W / 80 W (workstation). At these assumed draws, electricity comes to €8-20 a month per machine. The historical payback column divided purchase price by the planned €1,000/month of avoidable API spend. The [December estimate](#local-and-cloud-costs-at-five-to-ten-sessions) deducts electricity from the monthly savings before calculating payback. The pilot measures which charges actually disappear.

[![Models, sessions and throughput per machine, and a bar comparison of speed per call: Claude Opus 5.5 at 76 tok/s and GPT-6.1 Sol at 37 tok/s in the cloud, against about 17 tok/s per session for a GB10 running Qwen3.8-27B at eight sessions and about 80 tok/s per session for a RTX PRO 6000 at four requests.](../images/local-vs-cloud-worked-example-models.webp)](../images/local-vs-cloud-worked-example-models.webp)

*How to read the labels: "published" means a third-party benchmark that publishes its method, not a measurement of mine; "reported" means a user report nobody reproduced; "estimated" means computed from my workload. Only the two cloud bars come from my own calls.*

**What each machine has been shown to run with several agents.** Evidence is thin and mostly self-reported:

- **GB10, vLLM, 8 concurrent synthetic requests:** 313.4 tok/s aggregate for Qwen3-30B-A3B NVFP4, 289.0 for qwen3-coder-next INT4, 116-153 for gpt-oss-120b MXFP4. Ollama on the same box stays near single-stream speed because it does not batch: on qwen3-coder-next, 60.4 tok/s for 8 requests against 59.2 for one, where vLLM reaches 289.0; on Qwen3-30B-A3B, 87.5 against 85.2 ([sergioamsilva/dgx-spark-field-notes](https://github.com/sergioamsilva/dgx-spark-field-notes/blob/main/benchmarks/RESULTS.md)).
- **GB10, Qwen3.8-27B NVFP4, published recipes:** 122.8 tok/s aggregate at 8 streams with vLLM and DSpark speculative decoding ([kosztyua/Qwen3.8-27B-DGX-Spark](https://github.com/kosztyua/Qwen3.8-27B-DGX-Spark), measured August 15-16, 2026), 148 at 8 streams with SGLang and DFlash2 ([hasso5703/dgx-spark-qwen38](https://github.com/hasso5703/dgx-spark-qwen38)), and 84.3 to 105.8 at 10 requests with plain vLLM, without and with MTP ([Kubesimplify, August 17, 2026](https://blog.kubesimplify.com/qwen3-8-27b-on-dgx-spark)). That is 15 to 18 tok/s per session at eight sessions and 8 to 11 at ten, close to the 15 tok/s I need.
- **GB10, Qwen3.8 Flash-Next, one user report I no longer rely on:** 265.7 tok/s across 6 streams, 44.6 per stream ([lead list in evanwtf/local-llm issue 722](https://github.com/evanwtf/local-llm/issues/722), numbers self-reported). The NVFP4 checkpoint is 126 GiB, including a 47.7 GiB n-gram table, so it does not fit one Spark's 128 GB as shipped: a single Spark runs it only with that table read from NVMe, and SGLang then caps it at 8 concurrent requests with MTP ([SGLang cookbook](https://docs.sglang.io/cookbook/autoregressive/Qwen/Qwen3.8-Flash-Next), read October 22, 2026). The one reproducible recipe I found, on two Sparks, gives 97.9 tok/s aggregate at six streams, about 16 per stream ([tonyd2wild](https://github.com/tonyd2wild/Qwen3.8-Flash-Next-NVFP4-DGX-Spark)). The same lead list holds the only measured multi-agent run on two linked Sparks: two Codex agents at 36-38 tok/s combined.
- **RTX PRO 6000 Max-Q, one user report:** Claude Code with one orchestrator and up to three subagents on Qwen3.8 Flash-Next NVFP4, 326 tok/s aggregate at 4 running requests ([community results](https://github.com/jpezzulli/sglang-rtxpro6000/blob/pennyroyal-main-sm120-final/COMMUNITY-RESULTS.md), scheduler-log samples, not reproduced).
- **GB10, Qwen3.6-35B-A3B NVFP4, one community recipe (added October 24, 2026):** 95.1 tok/s for one stream and 317.0 tok/s aggregate at 8 streams, 41.1 per stream, with vLLM ≈0.26 and MTP at two tokens; the prompt size is not stated ([MiaAI-Lab](https://github.com/MiaAI-Lab/Unsloth-Qwen3.6-35b-NVFP4-DGX-Spark)). Two other recipes give 309.8 tok/s at 8 streams on an agent/tool task with DSpark ([sojufx](https://github.com/sojufx/Qwen3.6-35B-NVFP4-DGX-Spark-Recipe)) and 231 tok/s, 33 per request, with ≈20K-token prompts and about 25 s before the first token ([frischeDaten](https://huggingface.co/frischeDaten/Qwen3.6-VL-35B-A3B-NVFP4-DGX-Spark-VisionSafe)); the long-prompt run is the closest to a coding agent. Even that is more than twice Qwen3.8-27B's per-session rate at eight sessions, for a model with 3B active parameters whose vendor score is on SWE-bench Verified rather than Pro, so the two scores do not compare.
- **MacBook M5 Max (updated October 24, 2026):** with `Qwen3.6-35B-A3B-8bit` and an ≈8K shared prefix, `mlx-lm` reached 173.6 tok/s aggregate at five streams, about 40 per stream, while oMLX 0.6.4 stayed at 98.2 because of its block-aligned prefix cache on hybrid models ([details](#several-sessions-on-one-mac-the-throughput-is-shared)). A single session decodes at 131 tok/s at 1K of context and 104 at 32K on oMLX.
- **Mac Studio M5 Ultra:** the October evidence was limited to single-session figures (76 tok/s for gpt-oss-120b, in the [bandwidth section](#memory-bandwidth-prefill-and-ecc); 32-75 tok/s in self-reported M5 Max posts from the same lead list). **December 10 update:** IndyDevDan now reports ten agents on a 512 GB Ultra, with slowdown under load. See the [capacity demonstration and its evidence limits](#a-512-gb-mac-studio-capacity-is-not-task-throughput). This does not establish task success or per-agent tail latency for the workload above.

**Which open-weight model, as of October 22, 2026.** The only same-harness comparison I trust is Vals' Terminal-Bench 4.0 run, where every model gets the same minimal bash agent (Mini-SWE-agent, three passes): Claude Opus 5.5 65.15%, Sonnet 5.5 64.14%, GPT-6.1 Sol 55.05%, GPT-6 Sol 44.44%, then the best open-weight models, GLM-5.3 at 38.89% (753B, too large for any machine here), GLM-5.3-Flash 37.37% and DeepSeek-V4.1-Flash-1017 31.82% ([Vals, October 19, 2026](https://www.vals.ai/benchmarks/terminal-bench-4)). The best open model that fits two GB10s sits about 28 points under Opus 5.5 on that board. The models that fit one GB10 comfortably are not on it, so only their vendors' scores exist:

| Model | Size | License | Fits | Agentic coding score |
|---|---|---|---|---|
| [Qwen3.8-27B](https://huggingface.co/Qwen/Qwen3.8-27B) | 27B dense, ≈22 GB NVFP4 | Apache 2.0 | One GB10, the MacBook | SWE-bench Pro 61.7, vendor, Claude Code harness |
| [Laguna S 2.1](https://huggingface.co/poolside/Laguna-S-2.1-NVFP4) (Poolside) | 117.6B MoE, 8.5B active, ≈71 GB NVFP4 | OpenMDW-1.1, permissive | One GB10, the MacBook | SWE-bench Pro 59.4, vendor, Poolside harness |
| [GLM-5.3-Flash](https://huggingface.co/zai-org/GLM-5.3-Flash) | 320B MoE, 18B active, FP8 checkpoint | MIT | Two GB10s at about 4 bits | Terminal-Bench 4.0 37.37, Vals |
| [DeepSeek-V4.1-Flash-1017](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash) | 763B MoE on the model card (an earlier revision said 552B; checked Nov 3, 2026), 8B / 16B active | MIT | Two GB10s at 2.9 bpw (community TensorFold engine): 414 GB of files, the Engram tables stay on disk and the head node holds about 108 GiB ([recipe README](https://github.com/Elevatormusic/DeepSeek-V4.1-Flash-1017-EXL3-TensorFold-2x-DGX-Spark)) | Terminal-Bench 4.0 31.82, Vals |
| Qwen3.8 Flash-Next | 125B MoE + 51B n-gram table, 6B active | qwen-community-1.0, not Apache | One GB10 only with the table on NVMe | not on the Vals board |
| [Qwen3.6-35B-A3B](https://huggingface.co/Qwen/Qwen3.6-35B-A3B) (added Oct 24) | 35B MoE, 3B active, ≈20-26 GB at 4-6 bits | Apache 2.0 | One GB10, the MacBook | SWE-bench Verified 73.4, vendor |
| [KAT-Coder-V2.5-Dev](https://huggingface.co/Kwaipilot/KAT-Coder-V2.5-Dev) (Kwaipilot, added Oct 24) | 35B MoE, 3B active | Apache 2.0 | One GB10, the MacBook (same size class as Qwen3.6-35B-A3B) | SWE-bench Verified 69.40, labelled in-house reproduction |
| [Laguna XS 2.1](https://huggingface.co/poolside/Laguna-XS-2.1) (Poolside, added Oct 24) | 33B MoE, 3B active | OpenMDW-1.1 | One GB10, the MacBook | SWE-bench Verified 70.9, vendor |
| [Nemotron 3.5 Super VL 120B-A12B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Super-VL-120B-A12B-NVFP4) (NVIDIA, Oct 15, 2026) | 120B MoE, 12B active | OpenMDW-1.1 | One GB10 in NVFP4, per NVIDIA's card | SWE-bench Verified 71.07, Pro 51.30 (NVFP4), vendor |
| [Ling-3.0-flash](https://huggingface.co/inclusionAI/Ling-3.0-flash) (inclusionAI, added Oct 24) | MoE, 5.1B active; the card says 124B total in its text and 127B in its metadata | MIT | Not checked; ≈62 GB at 4 bits by simple arithmetic, before runtime and KV cache | SWE-bench Pro 56.6, vendor |

Vendor scores mix SWE-bench Verified and SWE-bench Pro, and different harnesses, so rows do not rank against each other; only the Vals column is same-harness. The five rows added on October 24 come from a model inventory run that day, with each card re-read; none of them has an independent agentic score yet. Licenses were read on each model card on October 22, 2026, except Flash-Next's, which comes from a [secondary write-up](https://www.systemdesign.academy/explained/qwen-3-8) and should be checked before client use. Two GB10s running DeepSeek-V4.1-Flash reach about 57 tok/s on prose and 92 on code for one stream, and about 140 tok/s in total at four streams, in a community recipe that quantizes to 2.9 bits without a published quality measurement ([Elevatormusic, October 17-18, 2026](https://github.com/Elevatormusic/DeepSeek-V4.1-Flash-1017-EXL3-TensorFold-2x-DGX-Spark)).

**October shortlist.** One GB10 128 GB on Linux with vLLM was the proposed execution host for requests that could not fall back to a hosted API. Qwen3.8-27B and Laguna S 2.1 were the local candidates, with GLM-5.3-Flash as a separate hosted comparator for eligible data. The cited recipes put Qwen3.8-27B at 15 to 18 tok/s per session at eight streams. That was a reason to test it under the intended load. The choice depended on task acceptance, prefill at real context lengths, and whether GLM-5.3-Flash improved outcomes enough to test a larger configuration.

### What $1,000 a month of Copilot credits buys

The same client also gives each person $1,000 a month of GitHub Copilot credits, so the cloud side deserves the same measured treatment. Copilot Business costs $19 per user per month and includes 1,900 GitHub AI Credits; Enterprise costs $39 and includes 3,900. Included credits go into one pool for the whole billing entity, one credit is $0.01, and each model is billed per million tokens ([GitHub, models and pricing](https://docs.github.com/en/copilot/reference/copilot-billing/models-and-pricing); [seats and billing cycles](https://docs.github.com/en/copilot/concepts/billing-and-usage/organizations-and-enterprises/seats-and-billing-cycles), both checked October 22, 2026). GitHub publishes its own per-model rates and does not promise they track Anthropic's; on the dates checked, its Claude rates matched Anthropic's list prices: Opus 5.5 is $4 input, $0.20 cached input, $5 cache write and $20 output; Sonnet 5.5 is $2 / $0.10 / $2.50 / $10. GPT-6.1 Sol matches Sonnet, and GPT-6 Astra costs $10 input and $50 output. Above 272K input tokens in one request, GPT models double their input and cache prices and raise output by half; Haiku 5.5 costs five times more above 100K.

**What happens at the limit.** Usage past the pooled allowance is billed at the same rates, and paid usage is on by default. When a user's budget runs out, GitHub halts that user's credit-consuming Copilot features, even if the organization pool still has credits, and "there is no automatic fallback to lower-cost models". Code completions and next edit suggestions are not billed in credits ([GitHub, usage-based billing for organizations and enterprises](https://docs.github.com/en/copilot/concepts/billing-and-usage/organizations-and-enterprises/billing), checked October 22, 2026). Prices are in US dollars; GitHub's [general terms](https://github.com/customer-terms/general-terms) (section 8.3) leave taxes to the customer, and the Copilot docs do not say how VAT applies to an EU business. A $1,000 user budget is therefore a hard stop, not a target.

[![What $1,000 of Copilot credits buys at a measured agentic pace: 874 hours on Haiku 5.5, 329 on Sonnet 5.5 or GPT-6.1 Sol, 219 on GPT-6 Sol, 164 on Opus 5.5 and 44 on GPT-6 Astra, against 176 hours for one full-time session.](../images/local-vs-cloud-copilot-hours.webp)](../images/local-vs-cloud-copilot-hours.webp)

**Per model.** Applying my measured session profile (97.5% of input read from cache, 15 tok/s generated) to those rates, with one full-time session counted as 176 hours (8 hours, 22 days):

| Model | Cost per active hour | Hours for $1,000 | Full-time sessions |
|---|---|---|---|
| Haiku 5.5, context over 100K | $1.14 | 874 h | 5 |
| Sonnet 5.5 | $3.04 | 329 h | 1.9 |
| GPT-6.1 Sol | $3.04 | 329 h | 1.9 |
| GPT-6 Sol | $4.58 | 219 h | 1.2 |
| Opus 5.5 | $6.09 | 164 h | 0.9 |
| GPT-6 Astra | $22.88 | 44 h | 0.25 |

In raw tokens, $1,000 buys 250 million Opus 5.5 input tokens or 50 million output tokens, twice that on Sonnet 5.5 or GPT Sol. At my mix it covers about 2.6 billion Opus tokens, of which only 64 million are uncached input and 9 million are output. Haiku 5.5 is priced at its long-context tier because agent sessions pass 100K tokens of context; below that it is five times cheaper. The GPT rows use the default tier: in my last 30 days, 6.5% of Codex calls crossed 272K input tokens and would cost more.

[![How many working days $1,000 lasts on two measured engagements: about 3 days on engagement A ($12,036 over 30 days) and 4 days on engagement B ($9,034), so a 22-day month would take $5,400 to $8,200 per person.](../images/local-vs-cloud-copilot-days.webp)](../images/local-vs-cloud-copilot-days.webp)

**On real projects.** Repricing 30 days of my Claude Code and Codex logs (September 22 to October 22, 2026, deduplicated calls, compressed Codex archives included) at Copilot rates, with the long-context tiers applied, gives $12,036 for one product engagement and $9,034 for another. Codex accounts for 80% and 54% of those totals. Per day, that is $388 mean and $312 weekday median for the first, with a worst day at $1,314, and $291 mean and $245 median for the second. $1,000 lasts about 3 working days on the first and 4 on the second. Moving everything to Sonnet 5.5 and GPT-6.1 Sol stretches it to 8 to 12 days and 7 to 8 days. At my current pace, a 22-day month would need $5,400 to $8,200 per person, or $1,900 to $3,000 on that cheaper pair. A first version of this section, published the same day, read only uncompressed Codex logs and reported $6,306 and $4,886.

Older models that Copilot no longer lists are priced at Anthropic's list rates. Codex logs report no cache writes: if GitHub bills uncached GPT input as cache writes ($2.50 instead of $2.00 per million), the Codex share rises by up to a quarter of its uncached-input cost. The biggest unknown is the harness: Copilot's agent is not Claude Code or Codex. GitHub states that it uses prompt caching for Anthropic models, that caches expire after 24 hours of inactivity for OpenAI models and one hour for most others, and that switching models, reasoning effort or tools mid-session sends the whole context again as fresh input; it publishes no hit rate ([GitHub, optimize AI usage](https://docs.github.com/en/copilot/tutorials/optimize-ai-usage); [model hosting](https://docs.github.com/en/copilot/reference/ai-models/model-hosting)). Without caching, the bill rises sharply.

[![Copilot credits or a Claude Max subscription: $1,000 of Copilot credits a month against Claude Max 5x at $100 a month, worth about $5,725 at Opus 5.5 API prices, and Claude Max 20x at $200, worth about $11,726.](../images/local-vs-cloud-copilot-vs-max.webp)](../images/local-vs-cloud-copilot-vs-max.webp)

**Against a Claude Max subscription.** Anthropic publishes no token quota for Max, only the relative 5x and 20x multipliers and weekly limits. SemiAnalysis priced a full month of each plan at Opus 5.5 list rates, on an agentic mix of 96.6% cached input: about $5,725 for Max 5x ($100) and $11,726 for Max 20x ($200) ([explainx.ai summary of the SemiAnalysis estimate](https://www.explainx.ai/blog/semianalysis-claude-vs-chatgpt-subscription-api-value-limit-testing-2026), October 2026; the full methodology is subscriber-only). That is 5.7 and 11.7 times the $1,000 Copilot budget for a tenth and a fifth of its price. The figure is a comparison index, not savings, and Anthropic can change the limits without notice.

---

## Switching providers at the CLI level

Everything above is about which hardware or API to run inference on. A separate, complementary problem is how to point Claude Code itself at whichever backend you picked without rewriting configuration every time. [cc-copilot-bridge](https://ccbridge.bruniaux.com/) is a routing layer for the Claude Code CLI that toggles between three backends with a three-character command: `ccd` for Anthropic direct (pay-per-token), `ccc` for a GitHub Copilot subscription, and `cco` for fully offline local inference via Ollama. It doesn't change any of the hardware-fit or cost math on this page, it changes which backend Claude Code talks to once you've decided. The public v1.5.3 reference documents a backend selected at launch. For per-request decisions, apply [the routing policy above](#route-each-request-by-data-policy) to each outbound payload. Worth flagging: the Copilot route relies on a reverse-engineered API, which the project's own documentation notes may violate GitHub Copilot's Terms of Service.

### Where the interface, tools, and inference run

You can open an agent interface on a laptop, run the coding worker and its tests on a dedicated host, and send eligible model requests to a hosted API. Switching that worker to a local inference endpoint changes where model calls run. It leaves the interface and the tool execution where you placed them.

Verify each boundary separately. Launch a disposable worker on the target host and use a harmless fixture to confirm the working directory, approval prompt, file edit, and test execution. Check isolation between users and accounts, then verify the model endpoint and egress for that worker. Finally replay concurrent requests and a reboot if unattended operation is part of the design. Overlapping responses in the interface alone establish neither where tools ran nor local inference capacity.

### Where the rest of this question lives

Choosing a backend other than Claude spans four pages, each answering a different question. Start from the one that matches yours.

| Your question | Page |
|---|---|
| Which hardware, and what does a token cost me to serve? | This page |
| How do I cap and attribute what developers spend? | [API Gateway for Claude Code at Scale](../ops/api-gateway.md) |
| Seats, service identities, or both? | [Subscription Strategy](../ops/subscription-strategy.md) |
| Is pointing Claude Code elsewhere legitimate at all? | [Pointing Claude Code at Another Backend](./ai-ecosystem.md#pointing-claude-code-at-another-backend) |

Two constraints cut across all four, and neither is a hardware or pricing question. An aggregator gives you one commercial contract but not one liability perimeter: routing to ten providers still means ten data policies to verify. And a published account of a large migration attributes its savings to model substitution plus a per-developer budget introduced together, not to the gateway itself. Neither point changes the hardware-fit math on this page; both change what a saving actually proves.
