From: Dan Dennedy <dan@dennedy.org>
Subject: Re: packet header and EMI
References: <web-4564789@beci.com>
In-Reply-To: <web-4564789@beci.com>
MIME-Version: 1.0
Message-Id: <200601270936.39439.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 27 09:41:01 2006
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Kenny Root <kenny@the-b.org>

On Thursday 26 January 2006 6:00 am, Kenny Root wrote:
> I want to be able to determine if the MPEG-2 stream I'm
> receiving from the source will be readable without having
> to probe the actual stream itself.
>
> Is there a reason that the encryption mode indicator part
> of the packet header isn't being tracked in raw1394? You
> can see the packet breakdown in the DTCP 5C whitepaper at
> http://www.dtcp.com/data/wp_spec.pdf on page 8.

The reason is that we implement IEEE 1394, not DTCP, and I doubt any of the 
implementors have read or even cared about DTCP.

> I don't know the full spec, but it looks like this field
> will be sent whenever the tag field is 1 and it would be
> the best way of determining whether the content is
> scrambled or not.

The IEEE 1394 spec defines the sy field as 4 bits, and this is delivered via 
the raw1394 iso recv handler as an unsigned character. I looked at the spec 
you linked to, and it uses the 3 upper bits of the sy for the extra 
information you look for, so you can just get to the EMI via a (sy >> 2) && 
0x03 inside the callback.

-- 
+-DRD-+



