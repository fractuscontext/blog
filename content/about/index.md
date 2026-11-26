---
title: 'About'
date: 2022-01-01
lastMod: 2026-11-28
draft: false
description: About this blog, about this theme, and about me
---

The blog is named the way it is to poke fun at Avant-Garde Furnishings on Currie Street in Adelaide, which was a real furniture store before it turned into an art bar that nobody has ever seen open, and which has looked like an abandoned Dadaist installation ever since 2019.

![Graphic design is my passion meme](./image.png)

I study Software Engineering, and in my spare time I also explore Human-Computer Interaction (HCI) and read about psychology.

This site started out as an attempt to design a website as ugly as possible while users could still work out how to use it (and while adhering to Nielsen Norman’s 10 Usability Heuristics), but it ended up over-engineered.

As a "good artist", I have decided not to copy others but to steal from them 😼, so:

- The navbar was inspired by [hexo-theme-cactus](https://github.com/probberechts/hexo-theme-cactus) and [Blackle Mori](https://www.blackle-mori.com/projects/nge-parody/)
- The `Writings/timeline` logic was inspired by [saicaca/fuwari](https://github.com/saicaca/fuwari)
- Some assets were recreated from [PAMS' PALACE](https://geocities.restorativland.org/SoHo/1045/) and [cyber.dabamos.de](https://cyber.dabamos.de/index.html)

Learn more about this theme at <https://github.com/fractuscontext/hugo-theme-floral-cities>.

If you have questions about, well, anything, find me on [/gh/](https://github.com/fractuscontext), or <a href="#" id="getEmail">click here to reveal my email</a> (JavaScript required, or inspect the page source).

<script>
  const getEmailEl = document.querySelector('#getEmail');
  const b64Email = 'Y2xhaXJlMjAyNnQgW2F0XSBwb3N0ZW8gW2RvdF0gbmV0';

  getEmailEl.addEventListener('click', (event) => {
    event.preventDefault();
    getEmailEl.replaceWith(document.createTextNode(atob(b64Email)));
  });
</script>
