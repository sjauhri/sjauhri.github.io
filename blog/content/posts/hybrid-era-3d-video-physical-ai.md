---
title: "Welcome Back to the Hybrid Era of 3D, Video, & Physical AI"
date: 2026-12-18
draft: true
ShowToc: false
description: "For years, we AI researchers had to choose between controllable hybrid methods and the raw performance of black-box end-to-end learning. Now that agents can do the engineering, we no longer have to choose..."
summary: "For years, we AI researchers had to choose between controllable hybrid methods and the raw performance of black-box end-to-end learning. Now that agents can do the engineering, we no longer have to choose..."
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

When the deep learning revolution began, many researchers and practitioners kept the structure they already knew how to engineer and let a network fill in the parts that were hard to write by hand. You would get the performance of learning and the control of engineering. Or so the hope went...

## The First Hybrid Era

Take robotics as an example. A popular approach was to keep a controllable physics model and learn on top of it. In TossingBot, a physics model estimated how fast to throw an object so it landed at a target, and a network learned only the correction on top <a class="cite" href="#ref-1">[1]</a>. Another recipe was to keep a systematic task and motion planner as the "System 2" reasoner, deciding what to do and in what order, and combine it with learned "System 1" skills that handled the actual contact with the world <a class="cite" href="#ref-2">[2]</a>. Networks were trained to guide planners <a class="cite" href="#ref-3">[3]</a>, or the planner was swapped for a language model that chained together a library of learned skills <a class="cite" href="#ref-4">[4]</a>. The structure stayed engineered, and learning lived inside the boxes.

<figure>
  <video src="/images/hybrid-tossingbot.mp4" poster="/images/hybrid-tossingbot-poster.jpg" autoplay muted loop playsinline preload="metadata"
         aria-label="A robot arm throws a banana into a box. Then the TossingBot architecture: an RGB-D heightmap feeds a perception network, then a grasping network and a throwing network. A physics box outputs an initial velocity estimate v-hat, and the throwing network adds a residual delta to it. Finally a close-up of the slide: a hybrid controller for throwing, Physics gives the initial estimate, Deep Learning the data-driven residual, v-hat plus delta equals v-final."></video>
  <figcaption>
    <p>A robotics hybrid. Learned networks picked where to grasp, a physics model provided an initial estimate of the throwing velocity (v̂), and a throwing network added only a learned residual (δ) on top <a class="cite" href="#ref-1">[1]</a>. Clip from the authors' video.</p>
  </figcaption>
</figure>

3D and video went through the same phase. For a while, the field kept the classical graphics pipeline, with meshes, materials, lighting and cameras, and replaced the renderer, or part of it, with a learned one <a class="cite" href="#ref-5">[5]</a>. Deferred neural rendering kept a mesh and learned the textures and the final image formation on top of it <a class="cite" href="#ref-6">[6]</a>. The gaming community had been doing a version of this for a long time, rendering with a conventional engine and letting a network upsample or enhance the frames, as DLSS does <a class="cite" href="#ref-7">[7]</a>.

Let's call these methods **hybrids**, half engineering and half deep learning, glued together by an intermediate representation such as a symbolic plan, a physics model, a mesh or a set of lights.

## The Bitter Lesson and Its Price

Again and again, these intermediate representations lost to direct end-to-end approaches, now famously (or infamously) described as the bitter lesson of AI <a class="cite" href="#ref-8">[8]</a>. General methods that scale with more data and compute beat methods that build in what we humans thought we knew. And hybrids lost out for a simple reason. **They couldn't generalize enough.**

Hybrids were bottlenecked by the expressivity and generality of their intermediate representation. A planner over symbolic states was great at stacking blocks on a table, and DLSS worked because the game engine handed the network exact depth and motion for every pixel. Step outside that zone, to deformable cloth, hair, liquids or a cluttered kitchen the planner has no symbols for, and hybrids fell apart. An engineer had to watch the outputs, tweak parameters until they looked right, and do it again for the next scene or task. That defeated the purpose. The whole point of learning was to not need a person in the loop.

So, slowly, end-to-end became the default. Robot policies went from pixels to torques <a class="cite" href="#ref-9">[9]</a> and then to large vision-language-action models <a class="cite" href="#ref-10">[10]</a>. Video models dropped explicit 3D and learned to simulate the world directly from data <a class="cite" href="#ref-11">[11]</a>. Even in 3D, feed-forward networks replaced hand-built reconstruction pipelines <a class="cite" href="#ref-12">[12]</a>, and novel-view synthesis moved towards minimal 3D inductive bias <a class="cite" href="#ref-13">[13]</a>. Entire PhDs were spent moving away from hybrids and scaling up data. Data and architecture seemed to be the only things that mattered.

<figure>
  <img src="/images/hybrid-end-to-end.png" loading="lazy" width="2040" height="927"
       alt="Two rows. Robotics, 2016: a robot camera image goes into an end-to-end network, which outputs torque curves for the arm's 7 joints. Video, 2024: a text prompt about a woman walking down a neon-lit Tokyo street goes into an end-to-end network, which outputs video frames of exactly that.">
  <figcaption>End-to-end performance maxxing. Robotics, with camera pixels in and motor torques out <a class="cite" href="#ref-9">[9]</a>. Video, with a text prompt in and video pixels out <a class="cite" href="#ref-11">[11]</a>. Torque curves illustrative.</figcaption>
</figure>

That win came at a real **price**. Neural networks were hard to interpret and hard to control, and editing was nearly impossible. Changing one thing meant changing weights, usually with a whole new training run. A few researchers kept talking about control, interpretability and guarantees to anyone who would listen. Most went end-to-end anyway. Not every researcher cared about reliability and guarantees, and the flashier demos paid the bills.

This also limited the impact on industry. A robot on a factory floor, a camera inspecting parts and a studio fixing one shot of a film all need to know why something happened, and to change exactly that. End-to-end models offered neither, so learning reached these settings slowly, and arguably this held fields like robotics back significantly. The field split into people who needed reliability and people chasing the next benchmark, and learning-based methods never had the impact they could have had.

Until now...

## Welcome Back to the Hybrid Era

In the last year or so, the script has flipped. Hybrids were always missing an engineer who never gets tired, and now we have one. **Agentic AI systems are essentially automating engineers.** The job of an engineer is to write code, check the output, tweak parameters until the output matches what was expected, and verify that it all works. Agents have become good at this loop thanks to reinforcement learning with verifiable rewards (RLVR) <a class="cite" href="#ref-14">[14]</a>, <a class="cite" href="#ref-15">[15]</a>, where models are trained against outcomes that can be checked automatically and reliably. An LLM can write robot reward code and keep the version whose trained policy succeeds most often <a class="cite" href="#ref-16">[16]</a>, write CAD programs scored by how closely the result matches a target shape <a class="cite" href="#ref-17">[17]</a>, or write the Blender code behind a video, rewarded when that code runs and passes automatic checks and when the rendered video matches the prompt <a class="cite" href="#ref-18">[18]</a>.

That changes the game for hybrids. The engineer babysitting the intermediate representation was exactly what kept them from scaling. Hand that job to an agent, and it's a different world.

Engineering with RLVR-trained agents can scale and generalize too. More compute buys more attempts, more checks, and algorithms custom-tuned to each situation, with no person in the loop.

<figure>
  <video src="/images/hybrid-muse-previs.mp4" style="max-width:400px;display:block;margin:0 auto" autoplay muted loop playsinline preload="metadata"
         aria-label="Top: a rough 3D previs of a wooden mannequin running across clay cliffs and diving into the sea. Bottom: the film Muse Video 2 made from it, a man diving off a limestone clifftop into the sea."></video>
  <figcaption>
    <p>A rough 3D previs (top) and the shot Muse Video 2 renders from it (bottom) <a class="cite" href="#ref-19">[19]</a>.</p>
  </figcaption>
</figure>

## Having Our Cake and Eating It Too

This time, we don't have to choose between control and performance. End-to-end models supply the data-driven expressivity, and agent-driven hybrids supply general-purpose control. The intermediate representation is code, a scene file or a plan written in words, so a person (or another agent) can read it, edit it, and steer it.

**Video.** Muse Video 2 turns a rough 3D previsualization (previs), with a stand-in human mesh and placeholder props, into a finished shot that keeps its camera, blocking and timing <a class="cite" href="#ref-19">[19]</a>. Alibaba's HappyWan can run inside Runway's agent, which gathers the reference images, clips and audio that steer it <a class="cite" href="#ref-20">[20]</a>. OpenAI says GPT-Ada built a rally car on a wet forest road as a fully editable Blender world, physics and sound included, from a written description <a class="cite" href="#ref-21">[21]</a>. Video-Coder trains this kind of agent with RL, so the code it writes builds a dynamic 3D draft whose structure and motion steer a video generator <a class="cite" href="#ref-18">[18]</a>.

**3D.** Articraft builds articulated objects by writing code, defining parts and joints and writing tests that check the result <a class="cite" href="#ref-22">[22]</a>. LiteReality-Agent treats reconstructing a room from an RGB-D scan as a coding problem, building articulated objects procedurally and calling an image-to-3D network as a tool for visually complex ones <a class="cite" href="#ref-23">[23]</a>. In our SimNet++ work <a class="cite" href="#ref-24">[24]</a>, agents reconstruct whole real scans as editable, part-based scene programs. Each object agent writes a reusable Blender program for its object, with parts, joints and physical properties, and iterative refinement recovers accurate object and joint poses. The payoff is that the result can be simulated easily. Building a scene from the ground up makes its parts, articulations and physics reliable, instead of reconstructing whole meshes with an image-to-3D model and then trying to cut them into parts and add joints afterwards.

{{< tabs caption="SimNet++ turns a real capture into an editable sim twin with parts, articulations and physical properties. The first tab swipes between the real input and the reconstructed twin rendered from the same camera pose <a class='cite' href='#ref-24'>[24]</a>." >}}
  {{< tab title="Real capture vs. sim twin" src="/images/hybrid-simnetpp-real-vs-twin.mp4" >}}
  {{< /tab >}}
  {{< tab title="Robot opening a drawer" src="/images/hybrid-simnetpp-drawer.mp4" >}}
  {{< /tab >}}
{{< /tabs >}}

**Robotics.** Generalist robot systems already split a high-level embodied reasoner, which plans and calls tools, from a VLA that executes <a class="cite" href="#ref-25">[25]</a>. Language models can also write the control code itself, calling perception and control APIs instead of outputting actions <a class="cite" href="#ref-26">[26]</a>. And frontier LLMs now drive robots directly through tools, looking at camera images, deciding where the gripper should go next and reading the outcome <a class="cite" href="#ref-27">[27]</a>.

Is this just a return to good old-fashioned AI, then? Not quite. Michael Black recently drew a useful comparison <a class="cite" href="#ref-28">[28]</a>. Good old-fashioned AI tried to write down how humans reason, and that failed, because reasoning had to be learned from data. Good old-fashioned computer vision encoded the geometry and physics of the world, which are as true today as they were back in the 2000s. That is the structure worth giving an agent, something that holds everywhere, like geometry, physics or a test that checks the result, rather than human-written algorithms that box the whole system in.

None of this comes with guarantees yet. But for the first time, the part we need to trust is something we can read, test and fix.

## What Comes Next

In 2027, I expect the field to master rich hybrid approaches, and for them to finally make a real difference in industry too.

**Can agents replace neural generative models?** Not so fast. Photoreal video still needs a learned pixel-level generator, just further down the chain. For high-dimensional, precise outputs, we should still let the data drive the generation. Similarly, in robotics, learned skills trained on data will still be needed for contact-rich, dexterous tasks. A robot-use agent can plan a bimanual task well and still drop a round nesting doll, because it moves too fast while holding it and nothing in its tool calls knows how the doll sits in the gripper <a class="cite" href="#ref-27">[27]</a>. Folding laundry <a class="cite" href="#ref-10">[10]</a> and the long tail of contact-rich tasks that are hard to script without experience are where learned policies still earn their place.

<figure>
  <video src="/images/hybrid-rua-dolls-slip.mp4" style="max-width:480px;display:block;margin:0 auto" autoplay muted loop playsinline preload="metadata"
         aria-label="Simulated top-down view of two robot arms on a table with nesting dolls. One gripper lifts a round doll, which slips out and falls on its side."></video>
  <figcaption>
    <p>A robot-use agent, a frontier model moving two arms through tool calls with no learned policy. The arm moves too fast while holding a round doll, and the doll slips out <a class="cite" href="#ref-27">[27]</a>.</p>
  </figcaption>
</figure>

**Can one model be trained to do both stages?** Not quite yet. π1 <a class="cite" href="#ref-29">[29]</a> reasons at the task level and the motion level inside one model, keeping a written plan and a memory of objects as it goes, and STARFlow Policy <a class="cite" href="#ref-30">[30]</a> plans in words and then generates continuous actions in the same autoregressive model. But I think we will still drive such models with a separate System 2, because it always helps to have a frontier model babysit the policy or give a high-level second opinion. In the π1 clip below, the robot keeps working at the container from the same spot and gets it open, but slowly and with a lot of effort. A high-level model that picks a better spot to grip the plastic lid could likely fix this.

<figure>
  <video src="/images/hybrid-pi1-container.mp4" autoplay muted loop playsinline preload="metadata"
         aria-label="A two-armed robot repeatedly working at the plastic lid of a container on a kitchen counter until it comes open."></video>
  <figcaption>
    <p>A π1 policy working on opening a plastic container. Clip via <a href="https://x.com/danialhasan/status/2133331469959401744">@danialhasan</a> <a class="cite" href="#ref-29">[29]</a>.</p>
  </figcaption>
</figure>

All this has a significant consequence for how we build such models. **Every low-level generative model, whether a robot policy, a video model or a 3D generator, has to be built to be steered, and can assume an agent will always be doing the steering.**

Some of the most important things to get right over the next few years are these.

1. **Verification.** The criteria, rewards and metrics we want agentic systems to hit.
2. **Interfaces.** Good interfaces between agents and learned models, expressive enough that they never become the bottleneck of the pipeline.
3. **Learning from experience.** Efficient ways to inform and improve agents as they gather experience, beyond in-context examples and full RLVR.

There are many right answers here, which makes this an exciting time to build and train hybrids. The structure is back. Let's make it count.

<section class="references" aria-labelledby="references">
<h2 id="references">References</h2>
<ol>
  <li id="ref-1">A. Zeng, S. Song, J. Lee, A. Rodriguez, T. Funkhouser. <a href="https://arxiv.org/abs/1903.11239">TossingBot: Learning to Throw Arbitrary Objects with Residual Physics</a>. RSS 2019 / IEEE T-RO 2020. <a href="https://tossingbot.cs.princeton.edu/">Project page</a>.</li>
  <li id="ref-2">C. R. Garrett, R. Chitnis, R. Holladay, B. Kim, T. Silver, L. P. Kaelbling, T. Lozano-Pérez. <a href="https://arxiv.org/abs/2010.01083">Integrated Task and Motion Planning</a>. Annual Review of Control, Robotics, and Autonomous Systems 2021.</li>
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
  <li id="ref-18">C. Wang, S. Gao, J. Hu, et al. <a href="https://arxiv.org/abs/2611.09894">Video-Coder: Reinforcing Agentic Coding for Video Generation</a>. arXiv 2026.</li>
  <li id="ref-19">Meta. <a href="https://research.meta.ai/blog/muse-video2-and-image2">Introducing Muse Video 2 and Muse Image 2</a>. December 2026.</li>
  <li id="ref-20">Alibaba. <a href="https://runway.com/product/happywan">HappyWan</a> (on Runway). December 2026.</li>
  <li id="ref-21">OpenAI. <a href="https://openai.com/index/voyager/">Introducing OpenAI Voyager</a> (GPT-Ada). December 2026.</li>
  <li id="ref-22">M. Zhou, R. Li, X. Lyu, Z. Song, Z. Huang, C. Zheng, C. Rupprecht, A. Vedaldi, S. Wu. <a href="https://arxiv.org/abs/2605.15187">Articraft: An Agentic System for Scalable Articulated 3D Asset Generation</a>. arXiv 2026. <a href="https://articraft3d.github.io/">Project page</a>.</li>
  <li id="ref-23">Z. Huang, Y. Li, J. Chiu, et al. <a href="https://arxiv.org/abs/2610.01863">LiteReality-Agent: An Agentic System for Interactable 3D Indoor Scene Reconstruction</a>. arXiv 2026.</li>
  <li id="ref-24">Q. Meng, S. Jauhri, A. Dai. <a href="https://arxiv.org/abs/2612.13621">SimNet++: From Real Captures to Physically Interactive Worlds</a>. arXiv 2026.</li>
  <li id="ref-25">Gemini Robotics Team. <a href="https://arxiv.org/abs/2510.03342">Gemini Robotics 1.5: Pushing the Frontier of Generalist Robots with Advanced Embodied Reasoning, Thinking, and Motion Transfer</a>. arXiv 2025.</li>
  <li id="ref-26">J. Liang, W. Huang, F. Xia, P. Xu, K. Hausman, B. Ichter, P. Florence, A. Zeng. <a href="https://arxiv.org/abs/2209.07753">Code as Policies: Language Model Programs for Embodied Control</a>. ICRA 2023.</li>
  <li id="ref-27">Z. Wang, Y. Dang, X. Shi, et al. <a href="https://arxiv.org/abs/2611.16009">JustRUA: A Controlled Study of GPT-6 Robot-Use Agents</a>. arXiv 2026. <a href="https://zefanw.github.io/JustRUA">Project page</a>.</li>
  <li id="ref-28">M. J. Black. <a href="https://x.com/Michael_J_Black/status/2129106508986093592">Good Old-Fashioned Computer Vision (GOFCV) is different from Good Old-Fashioned AI</a>. Post on X, December 2026.</li>
  <li id="ref-29">Physical Intelligence. <a href="https://www.pi.website/blog/pi1">π<sub>1</sub>: Expanding the Horizon of Physical Autonomy</a> (<a href="https://www.pi.website/download/pi1.pdf">tech report</a>). December 2026.</li>
  <li id="ref-30">Deng, Tong, Zhao, Dong, Park, Zheng, Liu, J. Gu. <a href="https://arxiv.org/abs/2612.16334">STARFlow Policy: Learning Robot Actions with Normalizing Flows</a>. arXiv 2026.</li>
</ol>
<p>The opening comic was generated with GPT Image 2.</p>
</section>
