// Copyright 2025 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// The site-wide footer.
final class DashFooter extends StatelessComponent {
  const DashFooter({super.key});

  @override
  Component build(BuildContext context) {
    return const footer(
      id: 'site-footer',
      attributes: {'data-nosnippet': 'true'},
      [
        div(classes: 'footer-section footer-main', [
          a(
            href: '/',
            classes: 'brand',
            attributes: {'title': 'Flutter'},
            [
              img(
                src: '/assets/images/cn/flutter-cn-logo-text-horizontal-white.svg',
                alt: 'Flutter logo',
                width: 164,
                height: 46,
              ),
            ],
          ),
          div(classes: 'footer-social-links', [
            a(
              href: 'https://youtube.com/@flutterdev',
              target: Target.blank,
              attributes: {
                'rel': 'noopener',
                'title': 'Flutter\'s YouTube channel',
              },
              [
                svg([
                  Component.element(
                    tag: 'use',
                    attributes: {
                      'href': '/assets/images/social/youtube.svg#youtube',
                    },
                  ),
                ]),
              ],
            ),
            a(
              href: 'https://github.com/flutter',
              target: Target.blank,
              attributes: {
                'rel': 'noopener',
                'title': 'Flutter\'s GitHub organization',
              },
              [
                svg([
                  Component.element(
                    tag: 'use',
                    attributes: {
                      'href': '/assets/images/social/github.svg#github',
                    },
                  ),
                ]),
              ],
            ),
            a(
              href: 'https://bsky.app/profile/flutter.dev',
              target: Target.blank,
              attributes: {
                'rel': 'noopener',
                'title': 'Flutter\'s Bluesky profile',
              },
              [
                svg([
                  Component.element(
                    tag: 'use',
                    attributes: {
                      'href': '/assets/images/social/bluesky.svg#bluesky',
                    },
                  ),
                ]),
              ],
            ),
            a(
              href: 'https://twitter.com/FlutterDev',
              target: Target.blank,
              attributes: {
                'rel': 'noopener',
                'title': 'Flutter\'s X (Twitter) profile',
              },
              [
                svg([
                  Component.element(
                    tag: 'use',
                    attributes: {'href': '/assets/images/social/x.svg#x'},
                  ),
                ]),
              ],
            ),
          ]),
        ]),
        div(classes: 'footer-section footer-tray', [
          div(classes: 'footer-licenses', [
            .text('引用中文内容需注明本站及链接作为出处，英文内容和示例代码均遵从源站授权协议。'),
            // ignore: lines_longer_than_80_chars
            // .text('Except as otherwise noted, this site is licensed under a '),
            // a(href: 'https://creativecommons.org/licenses/by/4.0/', [
            // ignore: lines_longer_than_80_chars
            //   .text('Creative Commons Attribution 4.0 International License,'),
            // ]),
            // .text(' and code samples are licensed under the '),
            // a(href: 'https://opensource.org/licenses/BSD-3-Clause', [
            //   .text('3-Clause BSD License.'),
            // ]),
          ]),
          div(classes: 'footer-utility-links', [
            ul([
              li([
                a(
                  href: '/tos',
                  attributes: {'title': 'Terms of use'},
                  [.text('使用条款')],
                ),
              ]),
              li([
                a(
                  href: '/brand',
                  attributes: {'title': 'Brand usage guidelines'},
                  [.text('品牌指南')],
                ),
              ]),
              li([
                a(
                  href: 'https://policies.google.com/privacy',
                  target: Target.blank,
                  attributes: {'rel': 'noopener', 'title': 'Privacy policy'},
                  [.text('隐私权说明')],
                ),
              ]),
              li([
                a(
                  href: '/security',
                  attributes: {'title': 'Security philosophy and practices'},
                  [.text('安全性')],
                ),
              ]),
              li([
                a(
                  href: '/disclaimer',
                  attributes: {'title': 'Flutter 社区中文资源网站特别说明及免责条款'},
                  [.text('免责声明')],
                ),
              ]),
              // docs.flutter.cn
              li([
                a(
                  href: 'https://beian.miit.gov.cn/',
                  target: Target.blank,
                  attributes: {'title': '京ICP备13029451号-3'},
                  [.text('京ICP备13029451号-3')],
                ),
              ]),
              li([
                a(
                  href: 'http://www.beian.gov.cn/portal/registerSystemInfo?recordcode=11010502062208',
                  target: Target.blank,
                  attributes: {'title': '京公网安备11010502062208号'},
                  [.text('京公网安备11010502062208号')],
                ),
              ]),
            ]),
            div(classes: 'footer-technology', [
              a(
                classes: 'jaspr-badge-link',
                href: 'https://jaspr.site',
                target: Target.blank,
                attributes: {
                  'rel': 'noopener',
                  'title':
                      'This site is built with the '
                      'Jaspr web framework for Dart.',
                },
                [
                  span([JasprBadge.light()]),
                  span([JasprBadge.lightTwoTone()]),
                ],
              ),
            ]),
          ]),
        ]),
      ],
    );
  }
}
