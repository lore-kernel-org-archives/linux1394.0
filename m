From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH] firewire: wait until PHY configuration packet was
	transmitted
Date: Mon, 24 Mar 2008 09:04:17 -0400
References: <tkrat.47c2348a94015e02@s5r6.in-berlin.de>
	<47E4DDFB.4050600@s5r6.in-berlin.de> <47E5D0B6.6090307@redhat.com>
In-Reply-To: <47E5D0B6.6090307@redhat.com>
MIME-Version: 1.0
Message-Id: <200803240904.18077.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux-kernel@vger.kernel.org

On Saturday 22 March 2008 11:38:30 pm Jarod Wilson wrote:
> Stefan Richter wrote:
> > Jarod Wilson wrote:
> >> Will double-check Monday that this solves never-ending (until panic) bus
> >
> > s/that/whether/? :-)
>
> Either one works here. I went with "that", because I'm reasonably
> certain that it does solve the problem and I'll just be confirming it,
> vs. suspecting it might and finding out whether it does or not... Or
> something like that. :)
[...]
> >> resets with a jmicron controller in the office

And it does in fact solve the constant bus reset problem on the jmicron 
controller.

-- 
Jarod Wilson
jwilson@redhat.com



