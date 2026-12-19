---
title: "Welcome Back to the Hybrid Era of 3D, Video, & Physical AI"
date: 2026-12-18
draft: true
ShowToc: false
description: "For a decade, end-to-end learning beat every half-engineered, half-learned hybrid. Agents that automate the engineer are changing that."
summary: "For a decade, end-to-end learning beat every half-engineered, half-learned hybrid. Agents that automate the engineer are changing that."
# Share card for X/LinkedIn: the wide comic on a 1.91:1 canvas (1691x885), with blank space along the bottom where X overlays the title.
# No title in the image, since X and LinkedIn both show it. The 4:3-based alternative is /images/hybrid-era-card.jpg.
socialImage: "/images/hybrid-era-card-wide.jpg"
# Shorter title for link previews only (X truncates long titles).
socialTitle: "Welcome back to Hybrid 3D, Video & Physical AI"
cover:
  image: "/images/hybrid-era-comic-4x3.jpg"
  alt: "Two comic panels, each with a banner reading ENGINEERED + LEARNED. 2019: a stressed engineer at a laptop builds a cracked 3D chair, and a neural network turns it into a blurry video marked with a red X, while a smug man in a BITTER LESSON BRO T-shirt says: End-to-end learning only. Hybrids won't generalize... 2026: an orange robot agent builds a clean 3D dining room, and the neural network turns it into a sharp video marked with a green check. The robot says: You're absolutely right! Performance is still only 95%. The Bitter Lesson Bro throws up his hands in shock."
  # The post itself opens with the full comic, so the cover is shown only on the index.
  hiddenInSingle: true
  relative: false
---

<figure>
  <img src="/images/hybrid-era-comic-4x3.jpg" loading="eager" width="1431" height="1073"
       alt="Two comic panels, each with a banner reading ENGINEERED + LEARNED. 2019: a stressed engineer at a laptop builds a cracked 3D chair, and a neural network turns it into a blurry video marked with a red X, while a smug man in a BITTER LESSON BRO T-shirt says: End-to-end learning only. Hybrids won't generalize... 2026: an orange robot agent builds a clean 3D dining room, and the neural network turns it into a sharp video marked with a green check. The robot says: You're absolutely right! Performance is still only 95%. The Bitter Lesson Bro throws up his hands in shock.">
  <figcaption>Then: a person builds and tunes the intermediate representation by hand, and the neural renderer can only be as good as that. Now: the agent does the engineering, and it scales. (Image generated with GPT Image 2.)</figcaption>
</figure>

When the deep learning revolution began, many researchers rushed to combine what they already knew how to engineer with the parts that deep learning did well. Years of engineering expertise were not going to be thrown away, so the natural move was to keep the engineered structure and let a network fill in the pieces that were hard to write by hand. You got the performance of learning and the control of engineering. Or so the hope went. For the next decade, the answer was that you could not have your cake and eat it too. That is finally changing.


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

## What End-to-End Asked of Us

Philosophically, it was hard for the community to leave its prior work behind, because end-to-end deep learning asked a lot. Interpretability was hand-wavy for neural networks. Controllability was difficult. Editability was non-existent: you cannot ask the weights to change one thing, and making something different usually meant a whole new forward pass, or a whole new training run.

Several researchers refused to let go of those nice properties, and talked about control, interpretability, guarantees and safety to anyone who would listen. Most people went end-to-end anyway, in search of performance. To be fair, not every problem needs interpretability or guarantees, and researchers tend to care less about reliability than industry does.

Industry, and robotics in particular, cares a lot about control and interpretability. But neural networks were the way forward, so the impact of robot learning in industry stayed limited, and arguably this has held robotics back significantly. Deep learning also seemed to pit two camps against each other for no good reason: the people who needed reliability, and the people chasing the next gains through networks, data and architectures. That split kept learning-based methods from spreading as far, and having as much impact, as they could have.

Until now.

## Welcome Back to the Hybrid Era

The current agentic revolution is a strange one, and it is making us rethink what we learned over the past decade. End-to-end is no longer the only way that works.

The reason is simple. **Agentic AI systems are essentially automating engineers.** The job of an engineer is to write code, check the output, tweak parameters until the output matches what was expected, and verify that it all works. That loop has improved immensely thanks to reinforcement learning with verifiable rewards (RLVR) <a class="cite" href="#ref-14">[14]</a>, <a class="cite" href="#ref-15">[15]</a>, where models are trained against outcomes that can be checked automatically, like unit tests passing. Coding agents now resolve a large fraction of real GitHub issues end to end <a class="cite" href="#ref-16">[16]</a>.

If engineering can be automated, and the automated engineer can generalize, that flips the script for hybrids. The engineer babysitting the intermediate representation was exactly what made hybrids fail to scale. Hand that job to an agent, and the hybrid is back.

This is also where the bitter lesson comes back in, from the other side. For a decade, its practical reading was simple: do everything end-to-end, because end-to-end was the only thing that scaled with data and compute. Duh. Hand-engineering did not scale, since every new scene, robot or task needed another round of a person's time. But that is no longer the case. Engineering a solution with RLVR-trained agents scales too: more compute buys more attempts, more checks and better fixes, with no person in the loop. The bitter lesson never said "no structure". It said bet on what scales. And now, hybrids scale.

## Having Our Cake and Eating It Too

And this time, we may actually get to have our cake and eat it too. Hybrid approaches driven by agents keep the properties end-to-end took away. The intermediate representation is code, a scene file or a plan written in words, so a person (or another agent) can read it, edit it, and steer it.

**Video.** Muse Video 2 takes a rough 3D previs, a blockout with a stand-in mannequin and placeholder props, and turns it into a finished shot that follows its camera, blocking and timing <a class="cite" href="#ref-17">[17]</a>. Code agents can now build those previs scenes in Blender themselves, from spatial blockouts all the way to articulated actions and part geometry <a class="cite" href="#ref-18">[18]</a>. Video-Coder trains exactly that kind of agent with RL: it writes code that builds a dynamic 3D draft of the scene, and the draft's structure and motion steer a downstream video generator <a class="cite" href="#ref-19">[19]</a>. The intermediate can also be lighter. Lyris has a vision-language model lay out a box for each object in the parts of the world the camera has not seen yet, then renders that layout along the camera path to guide a long video <a class="cite" href="#ref-20">[20]</a>, and LiVER has a scene agent turn instructions into a 3D scene whose layout, lighting and camera condition the video model <a class="cite" href="#ref-21">[21]</a>. Other systems put a planner in the loop with the video model: one plans the next segment, renders it and checks the result <a class="cite" href="#ref-22">[22]</a>, another has a trained planner call physics tools around an unmodified video generator and improves physical plausibility for both open and closed models <a class="cite" href="#ref-23">[23]</a>.

<figure>
  <video src="/images/hybrid-muse-previs.mp4" style="max-width:400px;display:block;margin:0 auto" autoplay muted loop playsinline preload="metadata"
         aria-label="Top: a rough 3D previs of a wooden mannequin running across clay cliffs and diving into the sea. Bottom: the film Muse Video 2 made from it, a man diving off a limestone clifftop into the sea."></video>
  <figcaption>
    <p>A rough 3D previs (top) and the shot Muse Video 2 renders from it (bottom), following its camera, blocking and timing <a class="cite" href="#ref-17">[17]</a>.</p>
  </figcaption>
</figure>

**3D.** In SimNet++ <a class="cite" href="#ref-24">[24]</a>, agents reconstruct real scans as editable, part-based scene programs. Each object agent writes a reusable Blender program for its object, with parts, joints and physical properties, and the result can be inspected and edited in place and loaded straight into a simulator. Agents also build 3D worlds from scratch: InfiniDream has a vision-language model write procedural code for open-ended, photorealistic worlds, from the assets to their placement <a class="cite" href="#ref-25">[25]</a>, and SceneOrchestra plans a whole trajectory of tool calls to assemble and edit a scene in one pass <a class="cite" href="#ref-26">[26]</a>.

{{< tabs caption="SimNet++ reconstructs real captures as editable scene programs that load straight into a simulator <a class='cite' href='#ref-24'>[24]</a>." >}}
  {{< tab title="Real capture to scene program" src="/images/hybrid-simnetpp-overview.mp4" >}}
  {{< /tab >}}
  {{< tab title="Robot opening a drawer" src="/images/hybrid-simnetpp-drawer.mp4" >}}
  {{< /tab >}}
{{< /tabs >}}

**Robotics.** Frontier LLMs now drive robots directly through tools, looking at camera images, deciding where the gripper should go next and reading the outcome <a class="cite" href="#ref-27">[27]</a>. Coding agents tune controllers from numeric and natural-language feedback, and the tuned controllers hold up on held-out test cases <a class="cite" href="#ref-28">[28]</a>. And generalist robot systems already split a high-level embodied reasoner, which plans and calls tools, from a VLA that executes <a class="cite" href="#ref-29">[29]</a>.

There still are not quite any guarantees (sorry, safety researchers). But we are getting close to the original promise of deep learning, and it is an exciting time.

## What Comes Next

In the next few years, I expect the field to develop rich hybrid approaches that can finally be used in industry too. A few predictions.

**Do we still need neural generative models at all?** Yes. Not so fast! To get video that looks real, we still need renderers that work in high-dimensional spaces, so data-driven generative AI is still very much needed, just further down the chain. The previs sets the camera and the blocking, and the video model makes it look like the real world. Similarly, in robotics, learned skills trained on data will still be needed for anything beyond pick and place: dexterous in-hand manipulation <a class="cite" href="#ref-30">[30]</a>, folding laundry <a class="cite" href="#ref-10">[10]</a>, and the long tail of contact-rich tasks nobody can script.

<figure>
  <video src="/images/hybrid-rubiks-dexterous.mp4" autoplay muted loop playsinline preload="metadata"
         aria-label="A robot hand solving a Rubik's cube in its palm, shown sped up."></video>
  <figcaption>
    <p>A learned in-hand manipulation policy solving a Rubik's cube, sped up 12× <a class="cite" href="#ref-30">[30]</a>: the kind of contact-rich skill that is learned from data, not scripted.</p>
  </figcaption>
</figure>

**If we just fine-tune LLM-style architectures, do we still need two stages?** π1 <a class="cite" href="#ref-31">[31]</a> reasons at the task level and the motion level inside one model, keeping a written plan and a memory of objects as it goes, and STARFlow Policy <a class="cite" href="#ref-32">[32]</a> plans in words and then generates continuous actions in the same autoregressive model. Not so fast here either. I think we will still want a separate System 2, because a frontier model will always be a good idea to babysit your robot policy, or to give a second, high-level opinion.

Take the π1 clip below. The robot keeps working at the plastic container from the same spot and does get it open, but it takes a while. A high-level model choosing where to hold the plastic would likely get there much faster. A generalist expert on top will always be useful, so we are never going to be rid of it.

<figure>
  <video src="/images/hybrid-pi1-container.mp4" autoplay muted loop playsinline preload="metadata"
         aria-label="A two-armed robot repeatedly working at the plastic lid of a container on a kitchen counter until it comes open."></video>
  <figcaption>
    <p>A π1 robot working open a plastic container. Clip via <a href="https://x.com/danialhasan/status/2133331469959401744">@danialhasan</a> <a class="cite" href="#ref-31">[31]</a>.</p>
  </figcaption>
</figure>

That has a consequence for how we build models. **Every low-level generative policy now needs to be inherently steerable, and can assume it will be driven by an agent.** The same goes for video generation and 3D generation: they will always be driven by agents.

This is all great news.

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
  <li id="ref-17">Meta. <a href="https://research.meta.ai/blog/muse-video2-and-image2">Introducing Muse Video 2 and Muse Image 2</a>. December 2026.</li>
  <li id="ref-18">C. Jiang, Z. Yang, Z. Li, et al. <a href="https://arxiv.org/abs/2612.02018">PrevisWorld: Benchmarking Agentic Video Creation through Multi-Level 3D Previsualization</a>. arXiv 2026.</li>
  <li id="ref-19">C. Wang, S. Gao, J. Hu, et al. <a href="https://arxiv.org/abs/2611.09894">Video-Coder: Reinforcing Agentic Coding for Video Generation</a>. arXiv 2026.</li>
  <li id="ref-20">C. Wang, J. Huang, R. de Lutio, et al. <a href="https://arxiv.org/abs/2611.31239">Lyris: Layout-Guided Long Video Generation with Persistent 3D Memory</a>. arXiv 2026.</li>
  <li id="ref-21">Z. Cai, T. Yang, Z. Chang, et al. <a href="https://arxiv.org/abs/2604.07966">Lighting-grounded Video Generation with Renderer-based Agent Reasoning</a>. CVPR 2026.</li>
  <li id="ref-22">C. Lin, Y. Tang, W. Zheng, et al. <a href="https://arxiv.org/abs/2612.21024">ReGen: Agentic Video World Modeling with Synergized Reasoning and Generation</a>. NeurIPS 2026.</li>
  <li id="ref-23">Y. Feng, J. Wang, C. Xu, et al. <a href="https://arxiv.org/abs/2605.18396">NEWTON: Agentic Planning for Physically Grounded Video Generation</a>. arXiv 2026.</li>
  <li id="ref-24">Q. Meng, S. Jauhri, A. Dai. <a href="https://arxiv.org/abs/2612.13621">SimNet++: From Real Captures to Physically Interactive Worlds</a>. arXiv 2026.</li>
  <li id="ref-25">Y.-C. Huang, H.-J. Chien, Z.-H. Huang, et al. <a href="https://arxiv.org/abs/2610.26853">InfiniDream: Open-Ended Photorealistic 3D Worlds Through Procedural Generation</a>. arXiv 2026.</li>
  <li id="ref-26">Y. He, K. Yu, M. Zwicker. <a href="https://arxiv.org/abs/2604.19907">SceneOrchestra: Efficient Agentic 3D Scene Synthesis via Full Tool-Call Trajectory Generation</a>. ECCV 2026.</li>
  <li id="ref-27">Z. Wang, Y. Dang, X. Shi, et al. <a href="https://arxiv.org/abs/2611.16009">JustRUA: A Controlled Study of GPT-6 Robot-Use Agents</a>. arXiv 2026.</li>
  <li id="ref-28">D. Risi, C. Brugnara, M. Mejari, M. Forgione, L. Roveda, D. Piga. <a href="https://arxiv.org/abs/2612.22550">Agentic Controller Design from Quantitative and Natural-Language Feedback</a>. arXiv 2026.</li>
  <li id="ref-29">Gemini Robotics Team. <a href="https://arxiv.org/abs/2510.03342">Gemini Robotics 1.5: Pushing the Frontier of Generalist Robots with Advanced Embodied Reasoning, Thinking, and Motion Transfer</a>. arXiv 2025.</li>
  <li id="ref-30">OpenAI, I. Akkaya, M. Andrychowicz, et al. <a href="https://arxiv.org/abs/1910.07113">Solving Rubik's Cube with a Robot Hand</a>. arXiv 2019.</li>
  <li id="ref-31">Physical Intelligence. <a href="https://www.pi.website/blog/pi1">π<sub>1</sub>: Expanding the Horizon of Physical Autonomy</a> (<a href="https://www.pi.website/download/pi1.pdf">tech report</a>). December 2026.</li>
  <li id="ref-32">Deng, Tong, Zhao, Dong, Park, Zheng, Liu, J. Gu. <a href="https://arxiv.org/abs/2612.16334">STARFlow Policy: Learning Robot Actions with Normalizing Flows</a>. arXiv 2026.</li>
</ol>
</section>
