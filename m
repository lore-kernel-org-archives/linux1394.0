Subject: Re: Jack Audio/MIDI/mLAN stuff - conversations here?
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <1046378686.8807.87.camel@insanity.tek.net>
References: <NDBBLGIKBJENLAMOLFHGEEPMBIAB.mknecht@controlnet.com> 
	<1046378686.8807.87.camel@insanity.tek.net>
Message-Id: <1046381486.21708.2051.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 13:32:09 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bob Ham <rah@bash.sh>
Cc: Mark Knecht <mknecht@controlnet.com>, Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-02-27 at 12:44, Bob Ham wrote:
> >    In that arena, I think the main issues at hand right now might be:
> > 
> > 1) Using the OHCI controller to generate and audio clock for Jack and Alsa
> > when the machine has no sound card.
> 
> Sounds like the right way to go.

I'd recommend trying to stay away from anything too OHCI specific.  Many
embedded devices will not have a PCI bus so they will have to use a
non-OHCI chip.

Just my $0.02.
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




