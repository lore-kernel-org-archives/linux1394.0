From: "Randy.Dunlap" <rddunlap@osdl.org>
Subject: Re: [Freebob-devel] firmware version
Message-Id: <20050421090324.57cc0c3b.rddunlap@osdl.org>
In-Reply-To: <1114086699.5085.42.camel@kino.dennedy.org>
References: <20050405173848.GU1111@conscoop.ottawa.on.ca>
	<4252FB57.90909@joow.be>
	<20050413201704.GC1111@conscoop.ottawa.on.ca>
	<425D975A.8050503@dennedy.org>
	<20050413230540.GF1111@conscoop.ottawa.on.ca>
	<1114086699.5085.42.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 21 09:04:01 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: scjody@modernduck.com, linux1394-devel@lists.sourceforge.net

On Thu, 21 Apr 2005 08:31:39 -0400 Dan Dennedy wrote:

| On Wed, 2005-04-13 at 19:05 -0400, Jody McIntyre wrote:
| > On Wed, Apr 13, 2005 at 06:04:10PM -0400, Dan Dennedy wrote:
| > > Jody McIntyre wrote:
| > > >allocation fix.  Multichannel ISO receive still sucks; it should be 
| > > >possible
| > > >to use both legacy and non-legacy modes at the same time, but with this
| > > 
| > > The point of deprecation is to eliminate worries such as this. The 
| > > legacy raw1394 iso API has been marked deprecated for the past two 
| > > libraw1394 releases.
| > 
| > If you're serious about removing it, you should probably add warnings to
| > the headers so that people building programs using the legacy calls know
| > they're deprecated.  Then we should add printk() messages when legacy
| > modes are used, advising users that they will disappear in a future
| > kernel version.  Finally, we can remove them from the kernel.  Does this
| > sound OK?  IMO we should fix the legacy modes or get rid of them...
| 
| I agree. I will address libraw1394.

If there is any kernel code to be removed, it should be
noted/added in
Documentation/feature-removal-schedule.txt

---
~Randy



