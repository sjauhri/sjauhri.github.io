---
title: "Welcome Back to the Hybrid Era of 3D, Video, & Physical AI"
date: 2026-12-18
draft: true
ShowToc: false
description: "TODO: one-line teaser shown on the blog index and share cards."
summary: "TODO: one-line teaser shown on the blog index and share cards."
# Share-card image for X/LinkedIn: a 1200x630 still.
# socialImage: "/images/hybrid-era-card.jpg"
# cover:
#   image: "/images/hybrid-era.gif"
#   alt: "TODO"
#   caption: 'TODO'
#   relative: false
---

TODO: Opening paragraph.

## Section One

TODO

<!-- FIGURE: System-1 policy struggling where a System-2 planner on top would help.
     Source: https://x.com/danialhasan/status/2133331469959401744 (Dec 16 2026, 25 s clip,
     a π₁ robot slowly working open a plastic-lid container). Video not yet copied locally. -->
<figure>
  <p><em>[Video placeholder]</em> A robot policy fighting a plastic-lid container (<a href="https://x.com/danialhasan/status/2133331469959401744">video</a>).</p>
  <figcaption>
    <p>TODO caption <a class="cite" href="#ref-1">[1]</a>.</p>
  </figcaption>
</figure>

## Section Two

TODO

<!-- FIGURE: Hybrid approach for robotics, STARFlow Policy: one autoregressive model that
     plans in words, then generates continuous actions conditioned on that plan.
     Source: https://x.com/thoma_gu/status/2133699760267595830, project page
     https://starflow-policy.github.io/ (overview video at
     /static/supplementary/media/heroes/starflow-policy-overview.mp4). -->
<figure>
  <p><em>[Video placeholder]</em> STARFlow Policy planning in words, then acting (<a href="https://starflow-policy.github.io/">project page</a>).</p>
  <figcaption>
    <p>TODO caption <a class="cite" href="#ref-2">[2]</a>.</p>
  </figcaption>
</figure>

## Section Three

TODO: video models. Meta released Muse Video 2 on Dec 16 2026 (4-30 s clips with synced
sound, continuation from a clip's last frame, video-to-video editing; reported #1 on the
Arena text-to-video leaderboard).

<!-- CANDIDATES, video model + agent hybrids (pick from these once the gist is in):
     - ReGen (NeurIPS 2026), arXiv 2612.21024, https://chenguolin.github.io/projects/regen
       VLM planner + causal diffusion video generator, sense-plan-act-verify loop.
     - NEWTON, arXiv 2605.18396, https://Newton026.github.io/newton
       Trained planner calls physics tools around a frozen video model (LTX-Video, Veo-3.1);
       VideoPhy-2 joint accuracy 21.4->29.7 (LTX), 30.7->37.4 (Veo).
     - StateStream, arXiv 2611.40451, https://colezwhy.github.io/statestream-page/
       Agent keeps a persistent world-state program over a frozen video generator.
     - Survey: Video Generation Meets Agent Harness, arXiv 2610.40191, https://agentic-videogen.github.io/
       Engines/agent-written programs hold world state, video models render. -->

<!-- 3D HYBRID EXAMPLE: SimNet++ (Meng, Jauhri, Dai; TUM), arXiv 2612.13621,
     https://kaldir.vc.cit.tum.de/simnetpp/, intro video https://youtu.be/8OmgbEpPqBw
     MLLM agents turn ScanNet++ captures into part-based scene/object programs with articulation
     and physics, then physically refine. 1,006 scenes, 189k objects, 224k joints. -->

<!-- FIGURE: Muse Video 2 example clip. Source TBD (Meta's launch page). -->
<figure>
  <p><em>[Video placeholder]</em> Muse Video 2 example.</p>
  <figcaption>
    <p>TODO caption <a class="cite" href="#ref-3">[3]</a>.</p>
  </figcaption>
</figure>

---

TODO: closing note.

<section class="references" aria-labelledby="references">
<h2 id="references">References</h2>
<ol>
  <li id="ref-1">Physical Intelligence. π₁ (Dec 2026). TODO: link to official announcement. Clip via <a href="https://x.com/danialhasan/status/2133331469959401744">@danialhasan</a>.</li>
  <li id="ref-2">TODO: Deng, Tong, Zhao, Dong, Park, Zheng, Liu, J. Gu. <a href="https://arxiv.org/abs/2612.16334">STARFlow Policy: Learning Robot Actions with Normalizing Flows</a>. arXiv 2026.</li>
  <li id="ref-3">Meta. Muse Video 2 (Dec 2026). TODO: link to Meta's launch page.</li>
</ol>
</section>
