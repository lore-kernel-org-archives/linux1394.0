Subject: Re: nodemgr in linux-2.4 = broken
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030326175631.A28537@morpheus>
References: <NDBBLGIKBJENLAMOLFHGMEEIBLAB.mknecht@controlnet.com>
	 <1048713396.9511.13.camel@localhost>  <20030326175631.A28537@morpheus>
Message-Id: <1048722020.9511.167.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 26 15:42:13 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-03-26 at 17:56, Dan Maas wrote:
> Guys, nodemgr in linux-2.4 is seriously broken. It is causing lots of
> crashes when inserting/removing the ohci1394 driver. See my previous
> two OOPS analyses on this list for typical cases.
> 
> I am going to test the bus-reset patch that Jim Radford recently
> posted to see if it helps.

I have noticed this too, and why I am using a slighter older revision at
the client in Florida--my ohci1394.c reports Rev 810. I applied my
nodemgr/sbp2 logical unit patch to this revision, and it is stable. I
think we should start looking at diffs after Rev 810. I'll try to eek
out some time to look at this because I want to make the client not
dependent upon a custom version.






