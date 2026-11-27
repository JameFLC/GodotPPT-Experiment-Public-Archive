# GodotPPT-Experiment-Public-Archive

![Godot PPT Thumbnail](https://github.com/JameFLC/jameflc.github.io/blob/gh-pages/images/thumbnails/PowerpointInGodot.webp?raw=true)

This repo contains a public archive of a project I developed as part of a presentation of a paper I did on the history of rendering light in video games back in 2024.

## DISCLAIMER

This repository is provided "AS IS", without warranties or guarantees of any kind, express or implied.
The repository author makes no guarantees regarding the accuracy, completeness, reliability, functionality, or suitability of the materials for any particular purpose.
The repository author shall not be held liable for any claims, damages, or other liabilities arising from the use, modification, distribution, or other dealings with the materials, to the extent permitted by applicable law.
This repository is an archive of a previous project and may contain outdated, incomplete, or unsupported materials.

This is a modified archive of the original project. It was a bespoke, one-time project, and all of the features in this repository were made with the sole goal of making the presentation.
It was made as a *solo project by hand* in my free time between February 2024 and April 2024 and was never intended to be reused as is in another context. It contains bugs (more on that later), and not a lot of effort went into making it easy to use for someone else.
You are also free to take inspiration from this and make your own project, and if you do, I would be happy to hear about it!

## LICENSE

Unless otherwise stated, the original code, documentation, and other materials in this repository are made available under the MIT No Attribution (MIT-0) License. (Though attributions are appreciated.)
You are free to use, copy, modify, merge, publish, distribute, sublicense, and/or sell these materials for any purpose, without requiring permission or attribution.
The MIT-0 license applies only to original materials for which the repository author holds the necessary rights. It does not automatically apply to third-party materials included in this repository.

**Third-party materials and acknowledgements**

This repository may contain or reference materials created by third parties, including software libraries, code snippets, images, assets, documentation, and other resources.
Such materials remain subject to their respective original licenses and copyright terms. Their inclusion in this repository does not imply ownership by the repository author or a change to their original licensing terms.
Where known, the original authors, copyright holders, source locations, and applicable licenses are documented in individual `.licence.txt` files in the same directories as the third-party content.
Users are responsible for reviewing and complying with the applicable licenses and terms governing third-party materials.
If a particular file or component contains its own license or copyright notice, that notice takes precedence over the general licensing statement in this repository.

If you find some third-party content with improper license documentation or attribution, leave an issue or contact me directly.
If you are the copyright holder of any third-party content and want it removed from this repository or modified, also leave an issue or contact me directly.

## Information

![3D Animated presentation](https://github.com/JameFLC/jameflc.github.io/blob/gh-pages/images/blog/GodotPPT/IntroAnimation.webp?raw=true)

With all of that being said, making a working slide system inside of Godot was super fun. I learned quite a lot about the underlying workings of Godot and presentation software.
If you are interested in learning more about the making of this project, you can look at the accompanying [blog post](https://www.jame.works/en/blog/godot-ppt) on my personal website.
There is also a primitive version of this project running in WASM embedded in the blog post.

This project is unfinished/on hold indefinitely. I won't accept pull requests or issues (except copyright-related ones).

## Tips for users or developers

Maybe don't use it as is. It is not finished or bug-free.
- The workflow is to create a "timeline" node hierarchy where each first child is a keyframe, and for each animated property, you need to add a new child node with a new keyframe.
- If an animation on one property is longer than a later animation on the same property and you skip quickly to the next keyframes, there is a chance that the second animation finishes before the first one, which will roll back the state at the end.

> **I want to make a presentation in Godot without too much work and have a system that won't glitch or require creating 300 nodes in the scene one by one.**

Great! I have good news for you!

One of the types of keyframes that I created was an AnimationPlayer keyframe. It can basically control an AnimationPlayer's playhead and play forward and backward with easing.
Its code is really simple, but it lets you scrub through the animation freely. By controlling the playhead, you can have one continuous animation that you can pause, accelerate, reverse, etc. Which is the only difference between a live presentation and an animated video.

If I had to redo this project, I would put all of the animations I want to do in one AnimationPlayer. In this same animation, I would have one channel representing "stop points" and just animate the playhead from one "stop point" time to another linearly, so I wouldn't have to create a ton of nodes to handle the timeline behavior.
With the example provided in this repository, you should be able to make a simple system that has 90% of the features this project has with 10% of the complexity.
There are still the speaker notes that would need to be integrated with it somehow, but that could probably be done in a cleaner way than currently implemented.
If you build this new system, tell me about it. I would be happy to learn about it.

## End

I hope this archive can be of value to somebody and might inspire some cool projects. Thanks for reading this README to the end.
No AI was used to generate any of the code or assets in this project. All original content was created entirely by hand.

![Thanks](https://github.com/JameFLC/jameflc.github.io/blob/gh-pages/images/blog/GodotPPT/Outro.webp?raw=true)
