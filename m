From: David Howells <dhowells@redhat.com>
In-Reply-To: <449BEBFB.60302@s5r6.in-berlin.de> 
References: <449BEBFB.60302@s5r6.in-berlin.de>
	<200606230904.k5N94Al3005245@shell0.pdx.osdl.net> 
Subject: Re: [patch 084/200] frv: ieee1394 is borken on frv 
Date: Fri, 23 Jun 2006 15:18:58 +0100
Message-ID: <30866.1151072338@warthog.cambridge.redhat.com>
Sender: dhowells@redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: akpm@osdl.org, scjody@modernduck.com, bcollins@ubuntu.com, dhowells@redhat.com, torvalds@osdl.org, viro@zeniv.linux.org.uk, linux1394-devel@lists.sourceforge.net

Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:

> I will have a look at the semaphore.count usage RSN. The sole offender
> is apparently ieee1394/nodemgr.c::fw_show_ne_tlabels_free(). It merely
> shows the value of a sysfs attribute. This function should use the
> weight of hpsb_tlabel_pool.pool instead of accessing
> hpsb_tlabel_pool.count.count.

It's not that it wants the count specifically that's the problem, it's that it
assumes it can just poke around in the struct semaphore to get it.  OTOH,
looking at the semaphore counter is probably a bad idea at any time outside of
the semaphore implementation itself.

David



