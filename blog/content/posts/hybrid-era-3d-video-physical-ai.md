---
title: "Welcome Back to the Hybrid Era of 3D, Video, & Physical AI"
date: 2026-12-18
draft: true
ShowToc: false
description: "For years, we AI researchers had to choose between controllable hybrid methods and the raw performance of black-box end-to-end learning. Now that agents can do the engineering, we no longer have to choose."
summary: "For years, we AI researchers had to choose between controllable hybrid methods and the raw performance of black-box end-to-end learning. Now that agents can do the engineering, we no longer have to choose."
# Share card for X/LinkedIn: the wide comic on a 1.91:1 canvas (1691x885), with blank space along the bottom where X overlays the title.
# No title in the image, since X and LinkedIn both show it. The 4:3-based alternative is /images/hybrid-era-card.jpg.
socialImage: "/images/hybrid-era-card-wide.jpg"
# Shorter title for link previews only (X truncates long titles).
socialTitle: "Welcome Back to Hybrid 3D, Video & Physical AI"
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
</figure>

When the deep learning revolution began, many researchers kept the structure they already knew how to engineer and let a network fill in the parts that were hard to write by hand. You got the performance of learning and the control of engineering. Or so the hope went...

## The First Hybrid Era

Take robotics as an example. A popular recipe was to keep a systematic task and motion planner as the "System 2" reasoner, deciding what to do and in what order, and combine it with learned "System 1" skills that handled the actual contact with the world <a class="cite" href="#ref-1">[1]</a>. TossingBot is a clean example of the idea: a physics model estimates how fast to throw an object so it lands in the target box, and a network learns only the correction on top, for objects that fly differently than the physics expects <a class="cite" href="#ref-2">[2]</a>. Networks were trained to guide the planner <a class="cite" href="#ref-3">[3]</a>, or the planner was swapped for a language model that chained together a library of learned skills <a class="cite" href="#ref-4">[4]</a>. The structure stayed engineered, and learning lived inside the boxes.

<figure>
  <video src="/images/hybrid-tossingbot.mp4" poster="/images/hybrid-tossingbot-poster.jpg" autoplay muted loop playsinline preload="metadata"
         aria-label="A robot arm throws a banana into a box. Then the TossingBot architecture: an RGB-D heightmap feeds a perception network, then a grasping network and a throwing network. A physics box outputs an initial velocity estimate v-hat, and the throwing network adds a residual delta to it. Finally a close-up of the slide: a hybrid controller for throwing, Physics gives the initial estimate, Deep Learning the data-driven residual, v-hat plus delta equals v-final."></video>
  <figcaption>
    <p>A classic hybrid. Learned networks pick where to grasp, a physics model gives an initial estimate of the throwing velocity (v̂), and a throwing network adds only a learned residual (δ) on top <a class="cite" href="#ref-2">[2]</a>. Clip from the authors' video.</p>
  </figcaption>
</figure>

3D and video went through the same phase. For a while, the field kept the classical graphics pipeline, with meshes, materials, lighting and cameras, and replaced the renderer, or part of it, with a learned one <a class="cite" href="#ref-5">[5]</a>. Deferred neural rendering kept a mesh and learned the textures and the final image formation on top of it <a class="cite" href="#ref-6">[6]</a>. The gaming community had been doing a version of this for a long time: render with a conventional engine, then let a network upsample or enhance the frames, as DLSS does <a class="cite" href="#ref-7">[7]</a>.

Many, many methods like this were proposed. Let's call them **hybrids**: half engineering, half deep learning, glued together by an intermediate representation such as a symbolic plan, a mesh or a set of lights.

## The Bitter Lesson and Its Price

Again and again, these intermediate representations lost to direct end-to-end approaches: the bitter lesson <a class="cite" href="#ref-8">[8]</a> in action. General methods that learn from more data and compute beat methods that build in what we think we know. And hybrids lost for a simple reason. **They never generalized.**

A hybrid was only as good as the engineering behind its intermediate representation. Where that representation could be engineered well, hybrids worked well. A planner over symbolic states does great at stacking blocks on a table, and DLSS works because the game engine hands the network exact depth and motion for every pixel. Step outside that zone, to deformable cloth, hair, liquids or a cluttered kitchen the planner has no symbols for, and hybrids fall apart. An engineer had to watch the outputs, tweak parameters until they looked right, and do it again for the next scene or task. That defeated the purpose: the whole point of learning was to not need a person in the loop.

So, slowly, end-to-end became the default. Robot policies went from pixels to torques <a class="cite" href="#ref-9">[9]</a> and then to large vision-language-action models <a class="cite" href="#ref-10">[10]</a>. Video models dropped explicit 3D and learned to simulate the world directly from data <a class="cite" href="#ref-11">[11]</a>. Even in 3D, feed-forward networks replaced hand-built reconstruction pipelines <a class="cite" href="#ref-12">[12]</a>, and novel-view synthesis moved towards minimal 3D inductive bias <a class="cite" href="#ref-13">[13]</a>. Entire PhDs were spent moving away from hybrids and scaling up data. Data and architecture were the only things that mattered.

<figure>
  <img src="/images/hybrid-end-to-end.png" loading="lazy" width="2040" height="927"
       alt="Two rows. Robotics, 2016: a robot camera image goes into one neural network, which outputs torque curves for the arm's 7 joints. Video, 2024: a text prompt about a woman walking down a neon-lit Tokyo street goes into one neural network, which outputs video frames of exactly that.">
  <figcaption>End-to-end in one picture. Robotics: camera pixels in, motor torques out <a class="cite" href="#ref-9">[9]</a>. Video: a text prompt in, video pixels out <a class="cite" href="#ref-11">[11]</a>. Everything in between is learned. Camera image and video frames from the papers; torque curves illustrative.</figcaption>
</figure>

That win came at a price. Neural networks were hard to interpret and hard to control, and editing was nearly impossible: changing one thing meant changing weights, usually with a whole new training run. A few researchers kept talking about control, interpretability and guarantees to anyone who would listen. Most went end-to-end anyway: not every problem needed guarantees, and the flashier demo won.

Industry paid the most. A robot on a factory floor, a camera inspecting parts and a studio fixing one shot of a film all need to know why something happened, and to change exactly that. End-to-end models offered neither, so learning reached these settings slowly, and arguably this held robotics back significantly. The field split into people who needed reliability and people chasing the next benchmark, and learning-based methods never had the impact they could have had.

Until now...

## Welcome Back to the Hybrid Era

End-to-end is no longer the only way that works. The reason is simple. **Agentic AI systems are essentially automating engineers.** The job of an engineer is to write code, check the output, tweak parameters until the output matches what was expected, and verify that it all works. Agents have become good at this loop thanks to reinforcement learning with verifiable rewards (RLVR) <a class="cite" href="#ref-14">[14]</a>, <a class="cite" href="#ref-15">[15]</a>, where models are trained against outcomes that can be checked automatically. The checks are not limited to unit tests. An LLM can write robot reward code and keep the version whose trained policy succeeds most often <a class="cite" href="#ref-16">[16]</a>, write CAD programs scored by how closely the result matches a target shape <a class="cite" href="#ref-17">[17]</a>, or learn to segment images with rewards for how well its masks line up with the truth <a class="cite" href="#ref-18">[18]</a>.

That flips the script for hybrids. The engineer babysitting the intermediate representation was exactly what kept them from scaling. Hand that job to an agent, and the hybrid is back.

This is also where the bitter lesson comes back in, from the other side. For a decade, its practical reading was simple: do everything end-to-end, because nothing else scaled with data and compute. Duh. But engineering with RLVR-trained agents scales too: more compute buys more attempts, more checks, and algorithms custom-tuned to each situation, with no person in the loop. The bitter lesson never said "no structure". It said bet on what scales. And now, finally, hybrids scale.

Is this just good old-fashioned AI, then? Not quite. Michael Black recently drew a useful line <a class="cite" href="#ref-19">[19]</a>. Good old-fashioned AI tried to write down how humans reason, and that failed: reasoning had to be learned from data. Good old-fashioned computer vision encoded the geometry and physics of the world, which are as true today as they were in 2000. His advice: "use math when you can and use reasoning when there's no math." That is the structure worth giving an agent: something that holds everywhere, like geometry, physics or a test that checks the result, not a hand-written algorithm that boxes the whole system in.

## Having Our Cake and Eating It Too

This time, we don't have to choose. End-to-end models supply the horsepower, and agent-driven hybrids hand back the steering wheel. The intermediate representation is code, a scene file or a plan written in words, so a person (or another agent) can read it, edit it, and steer it.

**Video.** Muse Video 2 takes a rough 3D previs, a blockout with a stand-in mannequin and placeholder props, and turns it into a finished shot that follows its camera, blocking and timing <a class="cite" href="#ref-20">[20]</a>. Alibaba's HappyWan runs inside Runway's agent, which gathers the reference images, clips and audio that steer it <a class="cite" href="#ref-21">[21]</a>. OpenAI's GPT-Ada built a rally car on a wet forest road in Blender from a written description, physics simulation and sound included, as a fully editable 3D world <a class="cite" href="#ref-22">[22]</a>. It tops Higgsfield's code-to-video leaderboard, ranked by blind human votes on videos rendered from each model's code, with GPT-6.3 Astra second <a class="cite" href="#ref-23">[23]</a>, <a class="cite" href="#ref-24">[24]</a>. And Video-Coder trains such an agent with RL: it writes code that builds a dynamic 3D draft of the scene, and the draft's structure and motion steer a downstream video generator <a class="cite" href="#ref-25">[25]</a>.

<figure>
  <video src="/images/hybrid-muse-previs.mp4" style="max-width:400px;display:block;margin:0 auto" autoplay muted loop playsinline preload="metadata"
         aria-label="Top: a rough 3D previs of a wooden mannequin running across clay cliffs and diving into the sea. Bottom: the film Muse Video 2 made from it, a man diving off a limestone clifftop into the sea."></video>
  <figcaption>
    <p>A rough 3D previs (top) and the shot Muse Video 2 renders from it (bottom) <a class="cite" href="#ref-20">[20]</a>.</p>
  </figcaption>
</figure>

**3D.** Agents now reconstruct the real world, not just generate new ones. Earlier work already turned scanned objects into code that spells out their parts and joints <a class="cite" href="#ref-26">[26]</a>. In our SimNet++ <a class="cite" href="#ref-27">[27]</a>, agents reconstruct whole real scans as editable, part-based scene programs: each object agent writes a reusable Blender program for its object, with parts, joints and physical properties. LiteReality-Agent treats reconstructing a room as a coding problem, editing a script that builds the scene until it matches the RGB-D scan <a class="cite" href="#ref-28">[28]</a>. The payoff is that the result can be simulated, not just looked at. An image-to-3D model hands back one fused mesh; an agent can loop over a keyboard and give every key its own joint.

{{< tabs caption="SimNet++ turns a real capture into an editable sim twin that loads straight into a simulator, articulated parts included. The swipe shows the real input and the reconstructed twin rendered from the same camera <a class='cite' href='#ref-27'>[27]</a>." >}}
  {{< tab title="Real capture vs. sim twin" src="/images/hybrid-simnetpp-real-vs-twin.mp4" >}}
  {{< /tab >}}
  {{< tab title="Robot opening a drawer" src="/images/hybrid-simnetpp-drawer.mp4" >}}
  {{< /tab >}}
{{< /tabs >}}

**Robotics.** Frontier LLMs now drive robots directly through tools, looking at camera images, deciding where the gripper should go next and reading the outcome <a class="cite" href="#ref-29">[29]</a>. Language models can also write the control code itself, calling perception and control APIs instead of outputting actions <a class="cite" href="#ref-30">[30]</a>. And generalist robot systems already split a high-level embodied reasoner, which plans and calls tools, from a VLA that executes <a class="cite" href="#ref-31">[31]</a>.

There are still no guarantees (sorry, safety researchers). But we are getting close to what the first hybrid era promised: the performance of learning with the control of engineering.

## What Comes Next

In the next few years, I expect the field to develop rich hybrid approaches that can finally be used in industry too.

**Can agents replace neural generative models?** Not so fast. Photoreal video still needs a learned generator, just further down the chain. Similarly, in robotics, learned skills trained on data will still be needed for anything contact-rich. A robot-use agent can plan a bimanual task well and still drop a round nesting doll, because nothing in its tool calls knows how to hold one <a class="cite" href="#ref-29">[29]</a>. Folding laundry <a class="cite" href="#ref-10">[10]</a> and the long tail of contact-rich tasks nobody can script are where learned policies earn their place.

<figure>
  <video src="/images/hybrid-rua-dolls-slip.mp4" style="max-width:480px;display:block;margin:0 auto" autoplay muted loop playsinline preload="metadata"
         aria-label="Simulated top-down view of two robot arms on a table with nesting dolls. One gripper lifts a round doll, which slips out and falls on its side."></video>
  <figcaption>
    <p>A robot-use agent, a frontier model moving two arms through tool calls with no learned policy, loses a round nesting doll from an unstable grasp <a class="cite" href="#ref-29">[29]</a>.</p>
  </figcaption>
</figure>

**Can one model do both stages?** π1 <a class="cite" href="#ref-32">[32]</a> reasons at the task level and the motion level inside one model, keeping a written plan and a memory of objects as it goes, and STARFlow Policy <a class="cite" href="#ref-33">[33]</a> plans in words and then generates continuous actions in the same autoregressive model. Not so fast here either. I think we will still want a separate System 2, because it will always help to have a frontier model babysit the policy, or give a high-level second opinion. In the π1 clip below, the robot keeps working at the container from the same spot and gets it open, but slowly. A high-level model choosing where to hold the plastic would likely get there faster.

<figure>
  <video src="/images/hybrid-pi1-container.mp4" autoplay muted loop playsinline preload="metadata"
         aria-label="A two-armed robot repeatedly working at the plastic lid of a container on a kitchen counter until it comes open."></video>
  <figcaption>
    <p>A π1 robot working open a plastic container. Clip via <a href="https://x.com/danialhasan/status/2133331469959401744">@danialhasan</a> <a class="cite" href="#ref-32">[32]</a>.</p>
  </figcaption>
</figure>

That has a consequence for how we build models. **Every low-level generative model, whether a robot policy, a video model or a 3D generator, should be built to be steered, and can assume an agent is doing the steering.**

So the most important thing to get right over the next few years is what we verify: the criteria, rewards and metrics we want agentic systems to hit. We also need good interfaces between agents and learned models, ones expressive enough that they never become the bottleneck of the pipeline. There are many right answers here. Let's find them, and watch our agents go brrr on our goals.

<section class="references" aria-labelledby="references">
<h2 id="references">References</h2>
<ol>
  <li id="ref-1">C. R. Garrett, R. Chitnis, R. Holladay, B. Kim, T. Silver, L. P. Kaelbling, T. Lozano-Pérez. <a href="https://arxiv.org/abs/2010.01083">Integrated Task and Motion Planning</a>. Annual Review of Control, Robotics, and Autonomous Systems 2021.</li>
  <li id="ref-2">A. Zeng, S. Song, J. Lee, A. Rodriguez, T. Funkhouser. <a href="https://arxiv.org/abs/1903.11239">TossingBot: Learning to Throw Arbitrary Objects with Residual Physics</a>. RSS 2019 / IEEE T-RO 2020. <a href="https://tossingbot.cs.princeton.edu/">Project page</a>.</li>
  <li id="ref-3">D. Driess, J.-S. Ha, M. Toussaint. <a href="https://arxiv.org/abs/2006.05398">Deep Visual Reasoning: Learning to Predict Action Sequences for Task and Motion Planning from an Initial Scene Image</a>. RSS 2020.</li>
  <li id="ref-4">M. Ahn, A. Brohan, N. Brown, et al. <a href="https://arxiv.org/abs/2204.01691">Do As I Can, Not As I Say: Grounding Language in Robotic Affordances</a>. CoRL 2022.</li>
  <li id="ref-5">A. Tewari, O. Fried, J. Thies, et al. <a href="https://arxiv.org/abs/2004.03805">State of the Art on Neural Rendering</a>. Computer Graphics Forum (Eurographics STAR) 2020.</li>
  <li id="ref-6">J. Thies, M. Zollhöfer, M. Nießner. <a href="https://arxiv.org/abs/1904.12356">Deferred Neural Rendering: Image Synthesis using Neural Textures</a>. ACM Transactions on Graphics (SIGGRAPH) 2019.</li>
  <li id="ref-7">NVIDIA. <a href="https://www.nvidia.com/en-us/geforce/technologies/dlss/">Deep Learning Super Sampling (DLSS)</a>. 2018–present.</li>
  <li id="ref-8">R. Sutton. <a href="http://www.incompleteideas.net/IncIdeas/BitterLesson.html">The Bitter Lesson</a>. 2019.</li>
  <li id="ref-9">S. Levine, C. Finn, T. Darrell, P. Abbeel. <a href="https://arxiv.org/abs/1504.00702">End-to-End Training of Deep Visuomotor Policies</a>. JMLR 2016.</li>
  <li id="ref-10">K. Black et al. <a href="https://arxiv.org/abs/2410.24164">π0: A Vision-Language-Action Flow Model for General Robot Control</a>. arXiv 2024.</li>
  <li id="ref-11">T. Brooks, B. Peebles, et al. <a href="https://openai.com/index/video-generation-models-as-world-simulators/">Video Generation Models as World Simulators</a>. OpenAI 2024.</li>
  <li id="ref-12">J. Wang, M. Chen, N. Karaev, A. Vedaldi, C. Rupprecht, D. Novotny. <a href="https://arxiv.org/abs/2503.11651">VGGT: Visual Geometry Grounded Transformer</a>. CVPR 2025.</li>
  <li id="ref-13">H. Jin, H. Jiang, H. Tan, et al. <a href="https://arxiv.org/abs/2410.17242">LVSM: A Large View Synthesis Model with Minimal 3D Inductive Bias</a>. ICLR 2025.</li>
  <li id="ref-14">N. Lambert, J. Morrison, V. Pyatkin, et al. <a href="https://arxiv.org/abs/2411.15124">Tülu 3: Pushing Frontiers in Open Language Model Post-Training</a>. arXiv 2024.</li>
  <li id="ref-15">DeepSeek-AI. <a href="https://arxiv.org/abs/2501.12948">DeepSeek-R1: Incentivizing Reasoning Capability in LLMs via Reinforcement Learning</a>. arXiv 2025.</li>
  <li id="ref-16">Y. J. Ma, W. Liang, G. Wang, et al. <a href="https://arxiv.org/abs/2310.12931">Eureka: Human-Level Reward Design via Coding Large Language Models</a>. ICLR 2024.</li>
  <li id="ref-17">Y. Guan, X. Wang, X. Xing, et al. <a href="https://arxiv.org/abs/2505.19713">CAD-Coder: Text-to-CAD Generation with Chain-of-Thought and Geometric Reward</a>. NeurIPS 2025.</li>
  <li id="ref-18">Y. Liu, B. Peng, Z. Zhong, Z. Yue, F. Lu, B. Yu, J. Jia. <a href="https://arxiv.org/abs/2503.06520">Seg-Zero: Reasoning-Chain Guided Segmentation via Cognitive Reinforcement</a>. arXiv 2025.</li>
  <li id="ref-19">M. J. Black. <a href="https://x.com/Michael_J_Black/status/2129106508986093592">Good Old-Fashioned Computer Vision (GOFCV) is different from Good Old-Fashioned AI</a>. Post on X, December 2026.</li>
  <li id="ref-20">Meta. <a href="https://research.meta.ai/blog/muse-video2-and-image2">Introducing Muse Video 2 and Muse Image 2</a>. December 2026.</li>
  <li id="ref-21">Alibaba. <a href="https://runway.com/product/happywan">HappyWan</a> (on Runway). December 2026.</li>
  <li id="ref-22">OpenAI. <a href="https://openai.com/index/voyager/">Introducing OpenAI Voyager</a> (GPT-Ada). December 2026.</li>
  <li id="ref-23">Higgsfield. <a href="https://higgsfield.ai/arena?board=llm">Higgsfield Arena: Code to Video (LLM) leaderboard</a>. Accessed December 21, 2026.</li>
  <li id="ref-24">OpenAI. <a href="https://openai.com/index/introducing-gpt-6-3-astra/">Introducing GPT-6.3 Astra</a>. 2026.</li>
  <li id="ref-25">C. Wang, S. Gao, J. Hu, et al. <a href="https://arxiv.org/abs/2611.09894">Video-Coder: Reinforcing Agentic Coding for Video Generation</a>. arXiv 2026.</li>
  <li id="ref-26">Z. Mandi, Y. Weng, D. Bauer, S. Song. <a href="https://arxiv.org/abs/2406.08474">Real2Code: Reconstruct Articulated Objects via Code Generation</a>. arXiv 2024.</li>
  <li id="ref-27">Q. Meng, S. Jauhri, A. Dai. <a href="https://arxiv.org/abs/2612.13621">SimNet++: From Real Captures to Physically Interactive Worlds</a>. arXiv 2026.</li>
  <li id="ref-28">Z. Huang, Y. Li, J. Chiu, et al. <a href="https://arxiv.org/abs/2610.01863">LiteReality-Agent: An Agentic System for Interactable 3D Indoor Scene Reconstruction</a>. arXiv 2026.</li>
  <li id="ref-29">Z. Wang, Y. Dang, X. Shi, et al. <a href="https://arxiv.org/abs/2611.16009">JustRUA: A Controlled Study of GPT-6 Robot-Use Agents</a>. arXiv 2026. <a href="https://zefanw.github.io/JustRUA">Project page</a>.</li>
  <li id="ref-30">J. Liang, W. Huang, F. Xia, P. Xu, K. Hausman, B. Ichter, P. Florence, A. Zeng. <a href="https://arxiv.org/abs/2209.07753">Code as Policies: Language Model Programs for Embodied Control</a>. ICRA 2023.</li>
  <li id="ref-31">Gemini Robotics Team. <a href="https://arxiv.org/abs/2510.03342">Gemini Robotics 1.5: Pushing the Frontier of Generalist Robots with Advanced Embodied Reasoning, Thinking, and Motion Transfer</a>. arXiv 2025.</li>
  <li id="ref-32">Physical Intelligence. <a href="https://www.pi.website/blog/pi1">π<sub>1</sub>: Expanding the Horizon of Physical Autonomy</a> (<a href="https://www.pi.website/download/pi1.pdf">tech report</a>). December 2026.</li>
  <li id="ref-33">Deng, Tong, Zhao, Dong, Park, Zheng, Liu, J. Gu. <a href="https://arxiv.org/abs/2612.16334">STARFlow Policy: Learning Robot Actions with Normalizing Flows</a>. arXiv 2026.</li>
</ol>
<p>The opening comic was generated with GPT Image 2.</p>
</section>
