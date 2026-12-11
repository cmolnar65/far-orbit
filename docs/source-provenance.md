# TradeWars C reference and redistribution review

The runnable C baseline uses [TradeWars C commit ab0ab7f867f7f93dcc040345be06ca04c78ad340](https://sourceforge.net/p/tradewarsc/code/ci/ab0ab7f867f7f93dcc040345be06ca04c78ad340/tree/). The baseline used the console source from that commit and generated its test database from the bundled seed. The separate Windows 0.75 release was inspected for license evidence.

| Material reviewed | Finding |
| --- | --- |
| [TradeWars C repository and project summary](https://sourceforge.net/projects/tradewarsc/) | The project summary lists “BSD License.” The pinned tree has game code, messages, documentation, and seed data. The review found no BSD license text or notice identifying the variant or the files it covers. |
| [TradeWars C 0.75 Windows source ZIP](https://sourceforge.net/projects/tradewarsc/files/0.75/) | The readme identifies the 2009 C port and says the seed is an export from Pascal TradeWars II. The archive supplies a license for Brian Pirie’s OpenDoors library. The review found no corresponding BSD notice for the game. The PHP CLI design uses Fido’s launcher and does not require OpenDoors. |
| [QuixPlus Pascal source archive](https://sourceforge.net/projects/tradewarsc/files/original%20source/) | The source and documentation identify earlier contributors and the BASIC ancestry. The archive includes code, messages, and data. The review found no explicit grant to adapt and redistribute those materials or a dated restriction that had expired. |
| [The C porter’s release announcement](https://virtuallyfun.com/2009/11/24/boring-weekend/) | The porter describes following the Pascal code and reusing its data and message files. This establishes provenance. The announcement gives no separate reuse terms for those materials. |

## Archive fingerprints

| Archive | SHA-256 |
| --- | --- |
| twc-0.75 win32 SOURCE.zip | `87b223b2ca9aaaeb03b4782ab296a8916f8abdb3aee9412223b3fed42327793e` |
| tw40-source.7z | `bb507d43031784b7638c6c76817ee556e03b829d468df7a68157d8274ed63d5b` |

## Implications for the PHP door

Permission to redistribute a direct translation of the reviewed code, text, and data remains unverified. The repository’s existing BSD-2-Clause license covers the original project contributions it licenses. It supplies no permission from upstream authors. A direct port would require a verifiable grant covering the exact upstream materials reused.

Age alone does not establish copyright expiration under U.S. law. Authorized publication without notice before March 1, 1989 can matter, subject to exceptions and possible cures. The archive’s dates and absent notices are insufficient to determine that for a specific release. Later additions require their own review. See the [U.S. Copyright Office duration FAQ](https://www.copyright.gov/help/faq/faq-duration.html) and [Circular 22](https://www.copyright.gov/circs/circ22.pdf).

An original PHP door can use general space-trading ideas such as sector travel, daily turns, and commodity markets, with its own name, implementation, text, and data. See the [U.S. Copyright Office overview](https://www.copyright.gov/history/copyright-exhibit/lifecycle/).
