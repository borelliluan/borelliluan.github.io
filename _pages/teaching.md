---
layout: page
permalink: /teaching/
title: Teaching
description:
nav: true
nav_order: 2
---

<dl class="teaching-list">
  <dt>2026</dt>
  <dd>
    <p><strong>Econometrics</strong> (Undergraduate, <em>honors</em>). Graduate Student Instructor for Professor Michael Jansson @ UC Berkeley.</p>
  </dd>

  {% for year in (2023..2024) reversed %}
  <dt>{{ year }}</dt>
  <dd>
    <p><strong>Econometrics</strong> (Graduate). Teaching Assistant for Professor Marcelo J. Moreira @ FGV EPGE.</p>
    <div class="teaching-materials">
      <span>
        <em>Problem Set Solutions</em>
        <span class="solution-links">
          {% for n in (1..4) %}
            <a href="https://www.luanborelli.com/assets/pdf/ps{{ n }}_{{ year }}.pdf" aria-label="{{ year }} problem set {{ n }} solutions">{{ n }}</a>{% unless forloop.last %} &middot;{% endunless %}
          {% endfor %}
        </span>
      </span>
      {% if year == 2024 %}
      <span>
        <em>Handouts</em>
        <a href="https://www.luanborelli.com/assets/pdf/ta_notes.pdf">Linear Algebra and Multivariate Statistics</a>
      </span>
      {% endif %}
    </div>
  </dd>
  {% endfor %}
</dl>
