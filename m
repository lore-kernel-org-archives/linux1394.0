Subject: Re: question about header size table in ohci1394.c
References: <1037224573.2799.1539.camel@stevek>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <1037224573.2799.1539.camel@stevek>
Message-ID: <m3n0ocfqlv.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Nov 14 01:28:06 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Steve Kinneberg <kinnebergsteve@acmsystems.com> writes:

> I'm wondering why the entry for TCODE_ISO_DATA is 2 in the array
> hdr_sizes[] when the header size for ISO packets is only 1 quadlet. 
> This code gets compiled out for little endian machines but does affect
> big endian machines.  From what I can tell from the code, it looks as
> though not only is the ISO header byte swapped (which is needed for
> big-endian machines) but so is the first quadlet of the data on
> big-endian machines.  Is this a bug, or could someone explain why the
> first 2 quadlets of ISO data is byte swapped on big endian machines?

It's because of the ohci packet data formats.  The ohci DMA engine
takes the packet headers in a non-standard format, and in the case of
isochronous packets, the header is split into two quadlets.  See 9.6
in the ohci specification.

Kristian




