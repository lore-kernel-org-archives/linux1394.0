Subject: Re: dvgrab stops working after some time.
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1042795904.1242.19.camel@x30>
References: <1042632832.1611.17.camel@x30>
	 <1042769712.779.33.camel@kino.dennedy.org> <1042793958.1239.11.camel@x30>
	 <20030117042125.A21624@morpheus>  <1042795904.1242.19.camel@x30>
Message-Id: <1042824961.778.63.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 17 09:48:01 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: q@nupi.com
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-01-17 at 04:31, q@nupi.com wrote:
> On Fri, 2003-01-17 at 10:21, Dan Maas wrote:
> > Is the Ricoh controller OHCI compatible? Or something else?
> it is OHCI compatible an works like a charm with raw1394.
> but with dv1394 i was not able to cat /dev/ieee1394/dv/host0/PAL/in.
> 
It depends upon your version of dv1394. The one that comes with 2.4.19
works but requires devfs or, in the absence of devfs, you must only use
char-171-32 for everything and adjust /proc for PAL usage (echo
format=PAL >/proc/bus/ieee1394/dv/host0/NTSC/in)

In kernel 2.4.20, dv1394 reception is really broken.

In the recent subversion revisions (applied to linux-2.4 branch about a
week ago), dv1394 should work fine.






