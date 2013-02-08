Date: Fri, 8 Feb 2013 15:30:00 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: "BUG: scheduling while atomic" after "firewire-ohci: Register
	access failure" (was: Zorin failure)
Message-ID: <20130208153000.36ec6ce9@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Levi Peterson <petersonlevi88@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Feb 08 Levi Peterson wrote:
> Upon attempted boot from Live CD it gave me these codes. I hope you can
> read them if not, send me an email back and I will type them out for you.

Your message was stuck in the list moderation queue because the
attachments were too big.  I forwarded them to myself, resized them a bit,
and uploaded them to bugzilla.kernel.org so that others can have a look:

https://bugzilla.kernel.org/show_bug.cgi?id=53511

Alas, the screenshots contain only a fraction of the kernel panic
messages.  Could you try once more to get the entire screen into the photo?

(Send it with "reply to all", then I will get it to my personal address
even if the message exceeds the linux1394-devel limit again, which is 150
kByte currently, and I can attach it to bugzilla as well.)

> it booted fine on a different computer before and now it's just not
> working. my computer itself runs just fine, but ubuntu has been acting very
> strange lately. I am attempting to install Zorin from a disc.
> is my other operating system corrupt and preventing the install?

No, if you boot an OS from an extra installation disc, then the presence
of another OS on the system HDD cannot cause a kernel crash of the
installer kernel like the one in your screenshot.

Do you have Ubuntu installed and want to install Zorin instead or
additionally?  If so, could you send the output of the commands "dmesg"
and "lspci -nnv" from a Ubuntu session?
-- 
Stefan Richter
-=====-===-= --=- -=---
http://arcgraph.de/sr/



