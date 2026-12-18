---
title: "Welcome Back to the Hybrid Era of 3D, Video, & Physical AI"
date: 2026-12-18
draft: true
ShowToc: false
description: "For a decade, end-to-end learning beat every half-engineered, half-learned hybrid. Agents that automate the engineer are changing that."
summary: "For a decade, end-to-end learning beat every half-engineered, half-learned hybrid. Agents that automate the engineer are changing that."
# Share-card image for X/LinkedIn: a 1200x630 still.
# socialImage: "/images/hybrid-era-card.jpg"
# cover:
#   image: "/images/hybrid-era.gif"
#   alt: "TODO"
#   caption: 'TODO'
#   relative: false
---

When the deep learning revolution began, many researchers rushed to combine what they already knew how to engineer with the parts that deep learning did well. Years of engineering expertise were not going to be thrown away, so the natural move was to keep the engineered structure and let a network fill in the pieces that were hard to write by hand.

## The First Hybrid Era

Take robotics as an example. A popular recipe was to keep a systematic task and motion planner as the "System 2" reasoner, deciding what to do and in what order, and combine it with learned "System 1" skills that handled the actual contact with the world <a class="cite" href="#ref-1">[1]</a>. Networks were trained to guide the planner <a class="cite" href="#ref-2">[2]</a>, or the planner was swapped for a language model that chained together a library of learned skills <a class="cite" href="#ref-3">[3]</a>. The structure stayed engineered, and learning lived inside the boxes.

3D and video went through the same phase. For a while, the field kept the classical graphics pipeline, with meshes, materials, lighting and cameras, and replaced the renderer, or part of it, with a learned one <a class="cite" href="#ref-4">[4]</a>. Deferred neural rendering kept a mesh and learned the textures and the final image formation on top of it <a class="cite" href="#ref-5">[5]</a>. The gaming community had been doing a version of this for a long time: render with a conventional engine, then let a network upsample or enhance the frames, from DLSS <a class="cite" href="#ref-6">[6]</a> to making GTA V look photorealistic <a class="cite" href="#ref-7">[7]</a>.

Many, many methods like this were proposed. Let's call them **hybrids**: half engineering, half deep learning, glued together by an intermediate representation such as a symbolic plan, a mesh or a set of lights.

## The Bitter Lesson

The lesson, again and again, was that these intermediate representations lost out to direct end-to-end approaches. This was the bitter lesson <a class="cite" href="#ref-8">[8]</a> in action: general methods that learn from more data and compute beat methods that build in what we think we know. And hybrids lost for a simple reason. **They never generalized.**

Generalization was hard because the intermediate representation was only as good as the engineering behind it. Where the representation could be predicted and engineered well, hybrids worked well. A planner over symbolic states does great at stacking blocks on a table, and a learned renderer on top of a clean mesh looks great on a rigid, well-scanned object. <!-- TODO: more concrete examples where hybrids worked well. --> Step outside that zone, to deformable cloth, hair, liquids or a cluttered kitchen the planner has no symbols for, and they fell apart, because there was always something in the representation that needed tuning for the new situation.

For hybrids where a network predicted the intermediate representation, it got worse. An engineer had to watch the outputs, tweak parameters until they looked right, and do it again for the next scene or task. That defeats the purpose entirely. The whole point of learning was to not need a person in the loop.

So, slowly, end-to-end became the default. Robot policies went from pixels to torques <a class="cite" href="#ref-9">[9]</a> and then to large vision-language-action models <a class="cite" href="#ref-10">[10]</a>. Video models dropped explicit 3D and learned to simulate the world directly from data <a class="cite" href="#ref-11">[11]</a>. Even in 3D, feed-forward networks replaced hand-built reconstruction pipelines <a class="cite" href="#ref-12">[12]</a>, and novel-view synthesis moved towards minimal 3D inductive bias <a class="cite" href="#ref-13">[13]</a>. Entire PhDs were spent moving away from hybrids, perhaps keeping some priors and structure, but most importantly scaling up data.

Data and architecture were everything.

Until now.

## Welcome Back to the Hybrid Era

The current agentic revolution is a strange one, and it is making us rethink what we learned over the past decade. End-to-end is no longer the only way that works.

The reason is simple. **Agentic AI systems are essentially automating engineers.** The job of an engineer is to write code, check the output, tweak parameters until the output matches what was expected, and verify that it all works. That loop has improved immensely thanks to reinforcement learning with verifiable rewards (RLVR) <a class="cite" href="#ref-14">[14]</a>, <a class="cite" href="#ref-15">[15]</a>, where models are trained against outcomes that can be checked automatically, like unit tests passing. Coding agents now resolve a large fraction of real GitHub issues end to end <a class="cite" href="#ref-16">[16]</a>.

If engineering can be automated, and the automated engineer can generalize, that flips the script for hybrids. The engineer babysitting the intermediate representation was exactly what made hybrids fail to scale.

<!-- ===================== TO BE CONTINUED (waiting on rest of the gist) ===================== -->

TODO: rest of the post.

<!-- EXAMPLES TO PLACE ONCE THE REST OF THE GIST IS IN -->

<!-- FIGURE: System-1 policy struggling where a System-2 planner on top would help.
     Source: https://x.com/danialhasan/status/2133331469959401744 (Dec 16 2026, 25 s clip,
     a π₁ robot slowly working open a plastic-lid container). Video not yet copied locally. -->
<figure>
  <p><em>[Video placeholder]</em> A robot policy fighting a plastic-lid container (<a href="https://x.com/danialhasan/status/2133331469959401744">video</a>).</p>
  <figcaption>
    <p>TODO caption <a class="cite" href="#ref-17">[17]</a>.</p>
  </figcaption>
</figure>

<!-- FIGURE: Hybrid approach for robotics, STARFlow Policy: one autoregressive model that
     plans in words, then generates continuous actions conditioned on that plan.
     Source: https://x.com/thoma_gu/status/2133699760267595830, project page
     https://starflow-policy.github.io/ (overview video at
     /static/supplementary/media/heroes/starflow-policy-overview.mp4). -->
<figure>
  <p><em>[Video placeholder]</em> STARFlow Policy planning in words, then acting (<a href="https://starflow-policy.github.io/">project page</a>).</p>
  <figcaption>
    <p>TODO caption <a class="cite" href="#ref-18">[18]</a>.</p>
  </figcaption>
</figure>

<!-- 3D HYBRID EXAMPLE: SimNet++ (Meng, Jauhri, Dai; TUM), arXiv 2612.13621,
     https://kaldir.vc.cit.tum.de/simnetpp/, intro video https://youtu.be/8OmgbEpPqBw
     MLLM agents turn ScanNet++ captures into part-based scene/object programs with articulation
     and physics, then physically refine. 1,006 scenes, 189k objects, 224k joints. -->

<!-- VIDEO: Muse Video 2 (Meta, Dec 16 2026): 4-30 s clips with synced sound, continuation from a
     clip's last frame, video-to-video editing; reported #1 on the Arena text-to-video leaderboard.
     CANDIDATES, video model + agent hybrids:
     - ReGen (NeurIPS 2026), arXiv 2612.21024, https://chenguolin.github.io/projects/regen
       VLM planner + causal diffusion video generator, sense-plan-act-verify loop.
     - NEWTON, arXiv 2605.18396, https://Newton026.github.io/newton
       Trained planner calls physics tools around a frozen video model (LTX-Video, Veo-3.1);
       VideoPhy-2 joint accuracy 21.4->29.7 (LTX), 30.7->37.4 (Veo).
     - StateStream, arXiv 2611.40451, https://colezwhy.github.io/statestream-page/
       Agent keeps a persistent world-state program over a frozen video generator.
     - Survey: Video Generation Meets Agent Harness, arXiv 2610.40191, https://agentic-videogen.github.io/
       Engines/agent-written programs hold world state, video models render. -->

<section class="references" aria-labelledby="references">
<h2 id="references">References</h2>
<ol>
  <li id="ref-1">C. R. Garrett, R. Chitnis, R. Holladay, B. Kim, T. Silver, L. P. Kaelbling, T. Lozano-Pérez. <a href="https://arxiv.org/abs/2010.01083">Integrated Task and Motion Planning</a>. Annual Review of Control, Robotics, and Autonomous Systems 2021.</li>
  <li id="ref-2">D. Driess, J.-S. Ha, M. Toussaint. <a href="https://arxiv.org/abs/2006.05398">Deep Visual Reasoning: Learning to Predict Action Sequences for Task and Motion Planning from an Initial Scene Image</a>. RSS 2020.</li>
  <li id="ref-3">M. Ahn, A. Brohan, N. Brown, et al. <a href="https://arxiv.org/abs/2204.01691">Do As I Can, Not As I Say: Grounding Language in Robotic Affordances</a>. CoRL 2022.</li>
  <li id="ref-4">A. Tewari, O. Fried, J. Thies, et al. <a href="https://arxiv.org/abs/2004.03805">State of the Art on Neural Rendering</a>. Computer Graphics Forum (Eurographics STAR) 2020.</li>
  <li id="ref-5">J. Thies, M. Zollhöfer, M. Nießner. <a href="https://arxiv.org/abs/1904.12356">Deferred Neural Rendering: Image Synthesis using Neural Textures</a>. ACM Transactions on Graphics (SIGGRAPH) 2019.</li>
  <li id="ref-6">NVIDIA. <a href="https://www.nvidia.com/en-us/geforce/technologies/dlss/">Deep Learning Super Sampling (DLSS)</a>. 2018–present.</li>
  <li id="ref-7">S. R. Richter, H. A. AlHaija, V. Koltun. <a href="https://arxiv.org/abs/2105.04619">Enhancing Photorealism Enhancement</a>. IEEE TPAMI 2022.</li>
  <li id="ref-8">R. Sutton. <a href="http://www.incompleteideas.net/IncIdeas/BitterLesson.html">The Bitter Lesson</a>. 2019.</li>
  <li id="ref-9">S. Levine, C. Finn, T. Darrell, P. Abbeel. <a href="https://arxiv.org/abs/1504.00702">End-to-End Training of Deep Visuomotor Policies</a>. JMLR 2016.</li>
  <li id="ref-10">K. Black et al. <a href="https://arxiv.org/abs/2410.24164">π0: A Vision-Language-Action Flow Model for General Robot Control</a>. arXiv 2024.</li>
  <li id="ref-11">T. Brooks, B. Peebles, et al. <a href="https://openai.com/index/video-generation-models-as-world-simulators/">Video Generation Models as World Simulators</a>. OpenAI 2024.</li>
  <li id="ref-12">J. Wang, M. Chen, N. Karaev, A. Vedaldi, C. Rupprecht, D. Novotny. <a href="https://arxiv.org/abs/2503.11651">VGGT: Visual Geometry Grounded Transformer</a>. CVPR 2025.</li>
  <li id="ref-13">H. Jin, H. Jiang, H. Tan, et al. <a href="https://arxiv.org/abs/2410.17242">LVSM: A Large View Synthesis Model with Minimal 3D Inductive Bias</a>. ICLR 2025.</li>
  <li id="ref-14">N. Lambert, J. Morrison, V. Pyatkin, et al. <a href="https://arxiv.org/abs/2411.15124">Tülu 3: Pushing Frontiers in Open Language Model Post-Training</a>. arXiv 2024.</li>
  <li id="ref-15">DeepSeek-AI. <a href="https://arxiv.org/abs/2501.12948">DeepSeek-R1: Incentivizing Reasoning Capability in LLMs via Reinforcement Learning</a>. arXiv 2025.</li>
  <li id="ref-16">C. E. Jimenez, J. Yang, A. Wettig, S. Yao, K. Pei, O. Press, K. Narasimhan. <a href="https://arxiv.org/abs/2310.06770">SWE-bench: Can Language Models Resolve Real-World GitHub Issues?</a>. ICLR 2024.</li>
  <li id="ref-17">Physical Intelligence. π₁ (Dec 2026). TODO: link to official announcement. Clip via <a href="https://x.com/danialhasan/status/2133331469959401744">@danialhasan</a>.</li>
  <li id="ref-18">Deng, Tong, Zhao, Dong, Park, Zheng, Liu, J. Gu. <a href="https://arxiv.org/abs/2612.16334">STARFlow Policy: Learning Robot Actions with Normalizing Flows</a>. arXiv 2026.</li>
</ol>
</section>
