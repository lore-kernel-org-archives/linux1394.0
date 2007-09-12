Message-ID: <46E81AD4.8000906@googlemail.com>
Date: Wed, 12 Sep 2007 18:59:00 +0200
MIME-Version: 1.0
Subject: Re: [3/4] 2.6.23-rc6: known regressions
References: <46E8187E.9000006@googlemail.com>
In-Reply-To: <46E8187E.9000006@googlemail.com>
From: Michal Piotrowski <michal.k.k.piotrowski@gmail.com>
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Karl Meyer <adhocrocker@gmail.com>, Florian Lohoff <flo@rfc822.org>, linux-usb-devel@lists.sourceforge.net, Ben Collins <ben.collins@ubuntu.com>, netdev@vger.kernel.org, Shish <shish@shishnet.org>, LKML <linux-kernel@vger.kernel.org>, Oliver Neukum <oliver@neukum.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, Pavel Machek <pavel@ucw.cz>, Francois Romieu <romieu@fr.zoreil.com>, Daniel Drake <dsd@gentoo.org>, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net, =?ISO-8859-2?Q?Toralf_F=F6rster?= <toralf.foerster@gmx.de>

Hi all,

Here is a list of some known regressions in 2.6.23-rc6.

Feel free to add new regressions/remove fixed etc.
http://kernelnewbies.org/known_regressions

List of Aces

Name                    Regressions fixed since 21-Jun-2007
Adrian Bunk                            10
Linus Torvalds                         6
Alan Stern                             5
Andi Kleen                             5
Hugh Dickins                           5
Trond Myklebust                        5
Andrew Morton                          4
Al Viro                                3
Alexey Starikovskiy                    3
Cornelia Huck                          3
David S. Miller                        3
Jens Axboe                             3
Stephen Hemminger                      3
Tejun Heo                              3



FireWire

Subject         : empty suspend stopped working around 2.6.23-rc4
References      : http://lkml.org/lkml/2007/9/11/326
Last known good : ?
Submitter       : Pavel Machek <pavel@ucw.cz>
Caused-By       : ?
Handled-By      : ?
Status          : unknown



Networking

Subject         : build #301 failed for 2.6.23-rc6-g0d4cbb5 in linux/drivers/net/wireless/libertas/
References      : http://lkml.org/lkml/2007/9/11/150
Last known good : ?
Submitter       : Toralf Förster <toralf.foerster@gmx.de>
Caused-By       : ?
Handled-By      : ?
Status          : unknown

Subject         : zd1211rw regression, device does not enumerate
References      : http://marc.info/?l=linux-usb-devel&m=118854967709322&w=2
                  http://bugzilla.kernel.org/show_bug.cgi?id=8972
Last known good : ?
Submitter       : Oliver Neukum <oliver@neukum.org>
Caused-By       : Daniel Drake <dsd@gentoo.org>
                  commit 74553aedd46b3a2cae986f909cf2a3f99369decc
Handled-By      : ?
Status          : unknown

Subject         : NETDEV WATCHDOG: eth0: transmit timed out
References      : http://lkml.org/lkml/2007/8/13/737
Last known good : ?
Submitter       : Karl Meyer <adhocrocker@gmail.com>
Caused-By       : ?
Handled-By      : Francois Romieu <romieu@fr.zoreil.com>
Status          : problem is being debugged

Subject         : Weird network problems with 2.6.23-rc2
References      : http://lkml.org/lkml/2007/8/11/40
Last known good : ?
Submitter       : Shish <shish@shishnet.org>
Caused-By       : ?
Handled-By      : ?
Status          : unknown



Regards,
Michal

--
LOG
http://www.stardust.webpages.pl/log/



