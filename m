Subject: RE: Minimize the latancy of DVTS
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <NDBBLGIKBJENLAMOLFHGKEPOBIAB.mknecht@controlnet.com>
References: <NDBBLGIKBJENLAMOLFHGKEPOBIAB.mknecht@controlnet.com>
Message-Id: <1046378496.20328.2046.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 12:42:27 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Dan Dennedy <dan@dennedy.org>, Dan Maas <dmaas@maasdigital.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-02-27 at 12:06, Mark Knecht wrote:
> >
> > I interpret clause 8.2.4.6 about determining the Cycle Master to say
> > that the IRM is responsible for setting the force_root bit (as well as
> > the other responsibilities in that section) in the absence of a bus
> > manager.
> 
> I agree, with a reservation --- 1394-2000 Clause 8.4.2.6A sets some
> additional requirements and options for how this should or can be done. We
> need to look at that also and defer to it over the original 1394-1995
> version. For instance, if we are implementing IRM capabilities, and we know
> we implement everything in the 1394-2000 spec, then we are allowed to set
> our own force_root bit. This includes things like the Channel 31 stuff and
> what not. I think that's been important in your ether1394 work?

Agreed.  

> 
> And this means we finally do away with the force_root hack as a means of

I think this hack has already been removed from ohci1934

I think all that's left is for someone to code up the results of this
discussion.  I'm looking into link fragmentation in eth1394 so I'll let
someone else have this bit of fun. :)

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




