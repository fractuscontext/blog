---
title: 'Friends 🐈‍'
draft: false
date:
---

Feel free to visit my friends around the web:

<script>
  fetch('./friends.html')
    .then((response) => {
      if (!response.ok) throw new Error(`HTTP ${response.status}`);
      return response.text();
    })
    .then((html) => {
      document.getElementById('friends-stub').innerHTML = html;
    })
    .catch(() => {
      document.getElementById('friends-stub').textContent = "Couldn't load the friends list.";
    });
</script>

<!-- Filled from friends.html, which flake.nix generates from friends.nix -->

<!--- nix run github:fractuscontext/blog-friends > content/friends/friends.html --->

<div id="friends-stub">
  <noscript>
    <p>The friends list needs JavaScript, but you can still <a href="friends.html">open the plain list</a>.</p>
  </noscript>
</div>

<div style="text-align: center; margin: 2rem 0;">
  <img
    src="./under-construction.gif"
    alt="Under Construction"
    style="max-width: 100%; height: auto; image-rendering: pixelated;"
  />

  <p style="margin-top: 1.5rem; font-family: monospace;">
    Guestbook is currently under construction 🔨

    友链申请: 請到 Pull Request <https://github.com/tcdw/friends>
  </p>
</div>
