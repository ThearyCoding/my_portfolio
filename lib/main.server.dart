/// The entrypoint for the **server** environment.
///
/// In static mode this runs at build time and pre-renders the full page to
/// `build/jaspr/index.html`, so search engines and link previews see the real
/// content and metadata without running JavaScript.
library;

import 'dart:convert';

import 'package:jaspr/dom.dart';
// Server-specific Jaspr import.
import 'package:jaspr/server.dart';

import 'app.dart';
// This file is generated automatically by Jaspr, do not remove or edit.
import 'main.server.options.dart';

/// Public URL of the deployed site. Update this (and web/robots.txt,
/// web/sitemap.xml) if you move to a custom domain.
const siteUrl = 'https://chorn-theary-portfolio.web.app/';

const _title = 'Chorn Theary · Full Stack Developer';
const _description =
    'Chorn Theary — Full Stack Developer from Phnom Penh building mobile apps, '
    'websites and APIs with Flutter, Jaspr and Node.js.';
const _image = '${siteUrl}icons/Icon-512.png';

void main() {
  Jaspr.initializeApp(options: defaultServerOptions);

  runApp(
    Document(
      title: _title,
      lang: 'en',
      meta: const {
        'description': _description,
        'author': 'Chorn Theary',
        'robots': 'index, follow',
        'theme-color': '#07090f',
        // Twitter / X card
        'twitter:card': 'summary',
        'twitter:title': _title,
        'twitter:description': _description,
        'twitter:image': _image,
      },
      head: [
        link(rel: 'canonical', href: siteUrl),

        // Open Graph (Facebook, LinkedIn, Telegram, Slack…)
        for (final (property, value) in const [
          ('og:type', 'profile'),
          ('og:site_name', 'Chorn Theary'),
          ('og:url', siteUrl),
          ('og:title', _title),
          ('og:description', _description),
          ('og:image', _image),
          ('og:image:width', '512'),
          ('og:image:height', '512'),
          ('og:image:alt', 'Chorn Theary logo'),
          ('og:locale', 'en_US'),
          ('profile:first_name', 'Theary'),
          ('profile:last_name', 'Chorn'),
        ])
          meta(attributes: {'property': property, 'content': value}),

        // Structured data for Google
        script(attributes: const {'type': 'application/ld+json'}, content: jsonEncode(_personJsonLd)),

        link(rel: 'preconnect', href: 'https://fonts.googleapis.com'),
        link(rel: 'preconnect', href: 'https://fonts.gstatic.com', attributes: const {'crossorigin': ''}),
        link(
          rel: 'stylesheet',
          href:
              'https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600'
              '&family=JetBrains+Mono:wght@400;700&family=Space+Grotesk:wght@500;600;700&display=swap',
        ),
        link(rel: 'stylesheet', href: 'styles.css'),
        link(rel: 'manifest', href: 'manifest.json'),
        link(rel: 'icon', href: 'favicon.ico'),

        // Fade sections in as they scroll into view.
        script(content: _revealScript),
      ],
      body: const App(),
    ),
  );
}

const _personJsonLd = {
  '@context': 'https://schema.org',
  '@type': 'Person',
  'name': 'Chorn Theary',
  'url': siteUrl,
  'image': _image,
  'jobTitle': 'Full Stack Developer',
  'description': _description,
  'address': {'@type': 'PostalAddress', 'addressLocality': 'Phnom Penh', 'addressCountry': 'KH'},
  'knowsAbout': ['Flutter', 'Dart', 'Jaspr', 'Node.js', 'ASP.NET', 'Java Spring', 'Mobile development', 'Web development'],
  'sameAs': ['https://github.com/ThearyCoding', 'https://www.linkedin.com/in/chorn-theary-22b191332'],
};

const _revealScript = '''
(() => {
  const io = new IntersectionObserver((entries) => {
    for (const e of entries) {
      if (e.isIntersecting) { e.target.classList.add('visible'); io.unobserve(e.target); }
    }
  }, { threshold: 0.12 });
  const scan = () => document.querySelectorAll('.reveal:not([data-obs])').forEach((el) => {
    el.dataset.obs = '1';
    io.observe(el);
  });
  scan();
  new MutationObserver(scan).observe(document.documentElement, { childList: true, subtree: true });
})();
''';
