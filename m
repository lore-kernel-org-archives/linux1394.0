From: "Randy.Dunlap" <rddunlap@osdl.org>
Subject: Re: linux1394.org website updates
In-Reply-To: <200302040057.h140vBKm006109@hirsch.in-berlin.de>
Message-ID: <Pine.LNX.4.33L2.0302031657290.2513-100000@dragon.pdx.osdl.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  3 17:01:05 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, dan@dennedy.org

On Tue, 4 Feb 2003, Stefan Richter wrote:

| On 31 Jan, Randy.Dunlap wrote:
| > | The SBP-2 driver is supported only as a loadable kernel module.
| > | (Is this still true?)
| >
| > It can be compiled into the kernel image in both 2.4.20 and
| > 2.5.59.
|
| There was a posting to linux1394-user just yesterday, saying this
| won't work reliably in 2.4.19 (often fails to detect SBP-2
| devices after a boot). I suppose the init code of sbp2 has not
| changed with regard to this issue since 2.4.19, but I may have
| missed it.

OK, so it can be compiled into the kernel, but then device
discovery doesn't quite work right, is that it?
And as a module, device discovery works correctly?

Thanks,
-- 
~Randy




