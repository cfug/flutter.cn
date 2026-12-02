// Copyright 2026, the Flutter authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that
// can be found in the LICENSE file.

import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';
import 'package:jaspr_content/jaspr_content.dart';
import 'package:site_shared/server_util.dart';

import '../components/layout/footer.dart';
import '../components/layout/header.dart';
import '../components/pages/consultants_cookie_snack.dart';
import '../models/content/banner_content.dart';
import '../utils/asset_utils.dart';
import '../utils/data_utils.dart';

class DefaultLayout extends PageLayout {
  @override
  Pattern get name => 'default';

  /// CSS classes to include on the document `<body>` element by default.
  List<String> get defaultBodyTags => const [];

  /// Whether pages using this layout support switching to a dark theme.
  ///
  /// When `true`, the saved theme preference is applied
  /// before the page paints and the site header includes a theme switcher.
  bool get supportsDarkMode => false;

  /// Additional font stylesheet URLs required by this layout.
  List<String> get additionalFontUrls => const [];

  /// The suffix for the document title of pages using this layout,
  /// unless a page sets its own `titleBase`.
  ///
  /// If `null`, falls back to the site's `titleBase`, if any.
  String? get titleBase => null;

  @override
  Component buildLayout(Page page, Component child) {
    final pageData = page.data.page;
    final siteData = page.data.site;
    final siteUrl = siteData['url'];
    if (siteUrl is! String) {
      throw Exception('Site URL not configured in site data.');
    }
    final siteBaseUrl = Uri.parse(siteUrl);

    final title = (pageData['title'] as String).trim();
    final description = (pageData['description'] as String).trim();

    if (title.isEmpty) {
      throw Exception('Page at ${page.path} can\'t have an empty title.');
    }
    if (description.isEmpty) {
      throw Exception('Page at ${page.path} can\'t have an empty description.');
    }

    final socialImage = switch (pageData) {
      {'socialImage': final String socialImage} when socialImage.isNotEmpty =>
        socialImage,
      {'socialImage': Object()} => throw Exception(
        'Page at ${page.path} has an invalid "socialImage". '
        'Must be a non-empty string if provided.',
      ),
      {'coverImage': {'url': final String coverImageUrl}} => coverImageUrl,
      _ => null,
    };
    // Only describe the social image with the cover image's alt text
    // if the cover image is also used as the social image.
    final socialImageAlt = switch (pageData) {
      {'socialImage': String()} => null,
      {'coverImage': {'alt': final String alt}} when alt.isNotEmpty => alt,
      _ => null,
    };
    final titleBase =
        (pageData['titleBase'] ?? this.titleBase ?? siteData['titleBase'])
            as String?;
    final documentTitle = titleBase == null ? title : '$title | $titleBase';

    final noIndex =
        pageData['noindex'] == true || pageData['noindex'] == 'true';
    final pageUrl = _absoluteUrl(siteBaseUrl, page.url);
    final canonicalUrl = switch (pageData['canonical']) {
      false || 'false' => null,
      final String url when url.trim().isNotEmpty => _absoluteUrl(
        siteBaseUrl,
        url.trim(),
      ),
      _ => noIndex ? null : pageUrl,
    };
    final socialPageUrl = canonicalUrl ?? pageUrl;

    return AsyncBuilder(
      builder: (context) async {
        final socialImageUrl = _absoluteUrl(
          siteBaseUrl,
          socialImage ?? context.asset('/images/flutter-logo-sharing.png'),
        );
        final banner = context.decodeJsonObject(
          'banner',
          BannerContent.fromJson,
        );

        return Document(
          title: documentTitle,
          head: [
            link(rel: 'icon', href: context.asset('/images/favicon.png')),
            link(
              rel: 'apple-touch-icon',
              href: context.asset('/images/favicon.png'),
            ),

            meta(name: 'description', content: description),
            if (noIndex) const meta(name: 'robots', content: 'noindex'),
            if (canonicalUrl != null)
              link(rel: 'canonical', href: canonicalUrl),
            meta(
              name: 'twitter:card',
              content: socialImage != null ? 'summary_large_image' : 'summary',
            ),
            const meta(name: 'twitter:site', content: '@flutterdev'),
            meta(name: 'twitter:title', content: title),
            meta(name: 'twitter:description', content: description),
            if (socialImage != null)
              meta(name: 'twitter:image', content: socialImageUrl),
            if (socialImageAlt != null)
              meta(name: 'twitter:image:alt', content: socialImageAlt),

            meta(attributes: const {'property': 'og:title'}, content: title),
            meta(
              attributes: const {'property': 'og:description'},
              content: description,
            ),
            meta(
              attributes: const {'property': 'og:url'},
              content: socialPageUrl,
            ),
            meta(
              attributes: const {'property': 'og:image'},
              content: socialImageUrl,
            ),
            if (socialImageAlt != null)
              meta(
                attributes: const {'property': 'og:image:alt'},
                content: socialImageAlt,
              ),

            // if (kGenerateMode)
            //   const meta(
            //     name: 'google-site-verification',
            //     content: 'HFqxhSbf9YA_0rBglNLzDiWnrHiK_w4cqDh2YD2GEY4',
            //   ),

            // Preload font and other script sources.
            const link(rel: 'preconnect', href: 'https://fonts.googleapis.cn'),
            const link(
              rel: 'preconnect',
              href: 'https://fonts.gstatic.cn',
              attributes: {'crossorigin': ''},
            ),
            // docs.flutter.cn
            const link(rel: 'preconnect', href: 'https://files.flutter-io.cn'),
            // const link(rel: 'preconnect', href: 'https://www.gstatic.com'),

            // docs.flutter.cn
            const link(
              href: 'https://files.flutter-io.cn/fonts/flutter/fonts.css',
              rel: 'stylesheet',
            ),
            const link(
              href: 'https://files.flutter-io.cn/fonts/material-icons/material-icons-symbols-outlined.css',
              rel: 'stylesheet',
            ),

            // Set up site fonts and icons.
            // const link(
            //   href: 'https://fonts.googleapis.com/css2?family=Google+Sans+Flex:opsz,wght@6..120,400..700&family=Google+Sans+Code:ital,wght@0,400..700;1,400..700&display=swap',
            //   rel: 'stylesheet',
            // ),
            // const link(
            //   href:
            //       'https://fonts.googleapis.com/css2?'
            //       'family=Material+Symbols+Rounded:'
            //       'opsz,wght,FILL,GRAD@20..48,400,0..1,0'
            //       '&display=block',
            //   rel: 'stylesheet',
            // ),
            for (final font in additionalFontUrls)
              link(rel: 'stylesheet', href: font),

            const script(
              src: 'https://files.flutter-io.cn/static/deps/lite-youtube/1.8.1/lite-youtube.js',
              attributes: {
                'type': 'module',
                'integrity':
                    'sha256-dSKwIYLvKdlkLGLp9ZRLJilBuGFSM5beizYOSvK1LeQ',
                'crossorigin': 'anonymous',
                'referrerpolicy': 'no-referrer',
              },
            ),

            // Load the managed cookie banner styles before our theme overrides.
            // const link(
            //   rel: 'stylesheet',
            //   href:
            //       'https://www.gstatic.com/glue/cookienotificationbar/'
            //       'cookienotificationbar.min.css',
            // ),

            // Set site styles.
            link(
              href: cacheBustedBuildAssetUrl('/main.css'),
              rel: 'stylesheet',
            ),

            // Initialize GTM after the cookie banner indicates.
            // If changing or removing the cookie banner setup,
            // ensure this setup is updated as well.
            // if (kGenerateMode)
            //   const script(
            //     content: '''
            //       window.dataLayer = window.dataLayer || [];
            //       function glueCookieNotificationBarLoaded() {
            //         (function(w,d,s,l,i){w[l]=w[l]||[];w[l].push({'gtm.start':
            //         new Date().getTime(),event:'gtm.js'});var f=d.getElementsByTagName(s)[0],
            //         j=d.createElement(s),dl=l!='dataLayer'?'&l='+l:'';j.async=true;j.src=
            //         'https://www.googletagmanager.com/gtm.js?id='+i+dl;f.parentNode.insertBefore(j,f);
            //         })(window,document,'script','dataLayer','GTM-ND4LWWZ');
            //       }
            //     ''',
            //   ),

            // The managed cookie script handles
            // regional visibility and dismissal.
            // If you change or remove this script,
            // revisit GTM initialization above.
            // Google could also update this script independently
            // requiring changes to our GTM setup.
            // const script(
            //   src:
            //       'https://www.gstatic.com/glue/cookienotificationbar/'
            //       'cookienotificationbar.min.js',
            //   attributes: {
            //     'data-glue-cookie-notification-bar-category': '2A',
            //     'data-glue-cookie-notification-bar-site-id': 'flutter.dev',
            //   },
            //   defer: true,
            // ),

            // docs.flutter.cn
            // Google tag (gtag.js)
            if (kGenerateMode)
              const script(
                src: 'https://www.googletagmanager.com/gtag/js?id=G-HPSFTRXK91',
                attributes: {
                  'async': 'true',
                },
              ),
            if (kGenerateMode)
              const script(
                content: '''
                  window.dataLayer = window.dataLayer || [];
                  function gtag(){dataLayer.push(arguments);}
                  gtag('js', new Date());
                  gtag('config', 'G-HPSFTRXK91');
                ''',
              ),
            if (kGenerateMode)
              const script(
                src: 'https://c.getopen.so/oa.js',
                attributes: {
                  'async': 'true',
                  'data-key': 'oa_pk_e45k56jQ95AYE2AaU88Sx9rBWBu52T8v',
                  'data-collector': 'https://c.getopen.so',
                },
              ),
          ],
          lang: 'zh',
          body: .fragment([
            if ([
                  ...defaultBodyTags,
                  if (page.data.page['bodyTags'] case final String pageBodyTags)
                    ...pageBodyTags.split(' '),
                ]
                case final bodyTags when bodyTags.isNotEmpty)
              Document.body(
                attributes: {'class': bodyTags.join(' ')},
              ),
            // The theme setting logic should remain before other scripts to
            // avoid a flash of the initial theme on load.
            if (supportsDarkMode) themeInitScript,
            Header(
              pageUrl: page.url,
              supportsDarkMode: supportsDarkMode,
              contrastLogoSrc: context.asset('/images/flutter-logo-white.svg'),
              defaultLogoSrc: context.asset('/images/flutter-logo.svg'),
              darkLogoSrc: context.asset('/images/flutter-logo-dark.svg'),
              banner: banner,
            ),
            child,
            const Footer(),
            if (page.url.contains('consultants'))
              const ConsultantsCookieSnack(),
          ]),
        );
      },
    );
  }
}

/// Resolves [url] against [siteBaseUrl] to produce an absolute URL.
///
/// If [url] already has a scheme, it's returned unchanged.
String _absoluteUrl(Uri siteBaseUrl, String url) =>
    Uri.parse(url).hasScheme ? url : siteBaseUrl.resolve(url).toString();
