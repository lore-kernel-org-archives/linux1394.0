Subject: Re: Dynamic ConfigROM Support
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <1054326020.2085.170.camel@ha008>
References: <1054242693.19130.117.camel@stevek> 
	<1054326020.2085.170.camel@ha008>
Message-Id: <1054327811.21201.293.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May 30 14:06:03 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Thanks for your input (and yours Ben).  I agree with Ben that generic
code to handle IEEE 1212 is the best route.  Unfortunately, my work
schedule is being altered such that I won't be able to work on it for a
couple months.  If someone else picks it up before I get to it, then
that's great.  If not, I'll be getting to it eventually.


On Fri, 2003-05-30 at 13:20, Dan Dennedy wrote:
> On Thu, 2003-05-29 at 17:11, Steve Kinneberg wrote:
> > What I'd like to know is does anybody have any problems with porting the
> > librom1394 code to kernel space or would the generic IEEE 1212 support
> > that Kristian started be the preferred route for kernel side dynamic
> > ConfigROM support.
> 
> I am not very happy with the rom manipulation code I have written. It is
> very inflexible but is easy just to set a simple, single unit directory
> entry (mainly for AV/C target, then eth1394). Much of the difficulty of
> the code and its lack of flexibility is due to the way it manages the
> rom image "in place." I think a design that has an abstract tree-like
> structure and generates a new image from it would be better.
> 
> 
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




