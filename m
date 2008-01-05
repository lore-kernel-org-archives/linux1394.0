Message-ID: <477ED784.1080704@s5r6.in-berlin.de>
Date: Sat, 05 Jan 2008 02:04:04 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: How to implement ieee1394_bus_type
References: <005901c84e54$20382930$60a87b90$@com>
In-Reply-To: <005901c84e54$20382930$60a87b90$@com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Backx <ben@bbackx.com>
Cc: linux1394-devel@lists.sourceforge.net

Ben Backx wrote:
> I'm in the development of a driver that's using a firewire-connection

Here is a question which I resisted to ask earlier:  Did you think about
implementing the driver in userspace?  Do you need other in-kernel
interfaces for your driver like sbp2 and eth1394 do?  If not, a
userspace implementation on top of libraw1394 (and maybe the video1394
userspace ABI) may be easier to implement, maintain, and deploy.
-- 
Stefan Richter
-=====-==--- ---= --=-=
http://arcgraph.de/sr/



