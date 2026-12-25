---
layout: page
permalink: /research/
title: Research
description:
nav: true
nav_order: 1
---

<!-- _pages/publications.md -->

<!-- Bibsearch Feature -->

{% include bib_search.liquid %}

<div class="publications research-list">
  <h2 id="working-papers">Working Papers</h2>
  {% bibliography --template research_entry --group_by none --query @*[journal=Working Paper] %}

  <h2 id="work-in-progress">Work in Progress</h2>
  {% bibliography --template research_entry --group_by none --query @*[journal=Work in Progress] %}

  <h2 id="publications">Publications</h2>
  {% bibliography --template research_entry --group_by none --query @*[related_only!=true,other_writing!=true,journal!=Working Paper,journal!=Work in Progress] %}

  <h2 id="other-writing">Other Writing</h2>
  {% bibliography --template research_entry --group_by none --query @*[other_writing=true] %}
</div>
