Subject: Re: question about header size table in ohci1394.c
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <m3n0ocfqlv.fsf@localhost.localdomain>
References: <1037224573.2799.1539.camel@stevek> 
	<m3n0ocfqlv.fsf@localhost.localdomain>
Message-Id: <1037293996.2506.2742.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Nov 14 09:15:02 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <hogsberg@users.sourceforge.net>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Thu, 2002-11-14 at 01:27, Kristian Hogsberg wrote:
> Steve Kinneberg <kinnebergsteve@acmsystems.com> writes:
> 
> > I'm wondering why the entry for TCODE_ISO_DATA is 2 in the array
> > hdr_sizes[] when the header size for ISO packets is only 1 quadlet. 
> > This code gets compiled out for little endian machines but does affect
> > big endian machines.  From what I can tell from the code, it looks as
> > though not only is the ISO header byte swapped (which is needed for
> > big-endian machines) but so is the first quadlet of the data on
> > big-endian machines.  Is this a bug, or could someone explain why the
> > first 2 quadlets of ISO data is byte swapped on big endian machines?
> 
> It's because of the ohci packet data formats.  The ohci DMA engine
> takes the packet headers in a non-standard format, and in the case of
> isochronous packets, the header is split into two quadlets.  See 9.6
> in the ohci specification.
> 

OK, I see that it needs 2 quadlets for the header when transmitting but
the receive appears to only use 1 quadlet for the header in buffer-fill
mode when receiving (section 10.6.1).  There's something going on that
allows this to work, and I'm just trying to understand it.

Thanks,
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




