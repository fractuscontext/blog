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
</div>

Join my friend list / 申請友鏈: PR at <https://github.com/fractuscontext/blog-friends>
