Subject: Re: What happened to raw1394_iso_xmit_init?!?!
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030228010432.A26467@morpheus>
References: <3E5EA4BB.7020507@keyww.com>  <20030228010432.A26467@morpheus>
Message-Id: <1046454661.6571.2101.camel@stevek>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="=-nyF78l19STAmRu79JFa1"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 09:52:03 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

--=-nyF78l19STAmRu79JFa1
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, 2003-02-27 at 22:04, Dan Maas wrote:
> Until I get the back-port going, you'll have to continue to use the
> SVN trunk. Which probably means kernel 2.5 for recent revs of the
> trunk - it's getting harder and harder to get it to work on 2.4.x.

Dan,
Here's a little patch that I have that allows me to use SVN trunk
version of ohci1394, ieee1394, raw1394, and eth1394 on 2.4 kernel.  You
may be able to use this as a starting point.

Just copy all the files used to build the ohci1394, ieee1394, and
raw1394 modules as well as the Makefile to your 2.4 kernel.  The patch
*should* apply without too many problems.  If you want the OUI database,
you'll need to tweek the Makefile and nodemgr.c portions of the patch
first.

(Note that the patch is against trunk version 803)

Hope this helps,
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com

--=-nyF78l19STAmRu79JFa1
Content-Disposition: attachment; filename=trunk-2.4.patch.gz
Content-Type: application/x-gzip; name=trunk-2.4.patch.gz
Content-Transfer-Encoding: base64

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

--=-nyF78l19STAmRu79JFa1--




