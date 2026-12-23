---
title: "Double Descent in Financial Time Series"
date: 2026-12-22
permalink: /posts/2026/12/double-descent-financial-time-series/
excerpt: "A short pointer to my 6.7960 project on whether double descent shows up in noisy financial data."
tags:
  - machine learning
  - finance
share: false
related: false
comments: false
---

Double descent is a really odd phenomenon. The traditional STATS/ML 101 story is that as you make a model bigger, test error falls, bottoms out, and then rises again as the model starts memorizing noise. The bias-variance tradeoff we learn in a first course in machine learning, basically. Double descent is what happens when you keep going anyway: as you keep adding parameters past the interpolation threshold, test error puzzlingly comes back down. So the model that interpolates every training point, noise included, generalizes better than the carefully sized one. That goes against most of what we are taught about overfitting, and we still don't fully understand why it happens in fully connected neural nets.

I wrote an informal blog post about a research project I worked on in [6.7960](https://deeplearning6-7960.github.io/2025/index.html) Deep Learning at MIT that synthesizes some findings about generalization patterns in noisy time-series data, for anyone who's interested in a casual discussion of the above: [Double Descent in Financial Time Series](https://nicwong.com/double-descent-in-financial-time-series/).
