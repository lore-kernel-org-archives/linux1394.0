Subject: Re: Dynamic ConfigROM Support
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030602233624.GS10102@phunnypharm.org>
References: <1054242693.19130.117.camel@stevek>
	<1054326020.2085.170.camel@ha008> <1054327811.21201.293.camel@stevek> 
	<20030602233624.GS10102@phunnypharm.org>
Message-Id: <1054602886.5718.324.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun  2 18:15:09 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Dan Dennedy <dan@dennedy.org>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Mon, 2003-06-02 at 16:36, Ben Collins wrote:
> On Fri, May 30, 2003 at 01:50:11PM -0700, Steve Kinneberg wrote:
> > Thanks for your input (and yours Ben).  I agree with Ben that generic
> > code to handle IEEE 1212 is the best route.  Unfortunately, my work
> > schedule is being altered such that I won't be able to work on it for a
> > couple months.  If someone else picks it up before I get to it, then
> > that's great.  If not, I'll be getting to it eventually.
> 
> Interested in some hit-and-miss programming? I can make a branch and
> then we can start shooting things into when we get a chance, not caring
> whether it builds, but just to get the ideas and structure in place.

If you have some ideas you want to throw in a branch, go for it.  I
don't have anything as concrete as even a data structure yet, though. 
I'll try to keep up with what happens there, but my newly revised
project schedule doesn't have me really digging into it until the end of
July.  If anyone spots a bug with the existing eth1394 driver, then I
can handle that.  It's just that I can't put major development effort
into IEEE 1212 code at the moment.

>From my brief glance at IEEE 1212-2001, there are basically 3 different
types of entities that I think would be mapped to data structures:

1. The bus information block which contains elements that all 1212 CSR
based busses (there are busses other than 1394 that use a CSR) must
implement and a bus dependent section.

2. Directories of which there are a different few varieties.

3. Leafs of which there are also a different few varieties.

I can't really go into any more details because I haven't poured over
IEEE 1212 that much yet.  It's not a very big document, but there'll be
a lot to getting the data structures right which I think will be key to
a usable implementation.


-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




