---
layout: default
title: 同济大学通用课程报告 LaTeX 模板
---

{% comment %}Architect supplies the title. Render Markdown links and the GitHub alert for web readers.{% endcomment %}
{% capture readme %}{% include_relative README.md %}{% endcapture %}
{% capture heading %}<h1>{{ page.title }}</h1>{% endcapture %}
{% assign source = site.github.repository_url | append: '/blob/main/' %}
{% capture notice %}({{ source }}docs/NOTICE.md){% endcapture %}
{% assign english = source | append: 'README-EN.md' %}
{{ readme
  | remove_first: heading
  | replace_first: '[!IMPORTANT]', '**提交提醒**'
  | replace_first: 'README-EN.md', english
  | replace: '(docs/NOTICE.md)', notice
}}
